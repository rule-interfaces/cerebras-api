#if Streaming
    public import Byte
    public import Cerebras
    import HTTP
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_9110
    public import JSON
    import WHATWG_HTML
    public import WHATWG_HTML_Server_Sent_Events

    extension Cerebras {
        public struct Events<Element: JSON.Coded, Chunks: AsyncSequence> where Chunks.Element == [Byte] {
            private let chunks: Chunks

            init(_ chunks: Chunks) {
                self.chunks = chunks
            }
        }
    }

    extension Cerebras.Events: Sendable where Chunks: Sendable {}

    extension Cerebras.Events: AsyncSequence {
        public typealias Failure = Cerebras.Failure

        public struct AsyncIterator: AsyncIteratorProtocol {
            private var chunks: Chunks.AsyncIterator
            private var source = WHATWG.HTML.Event.Source()
            private var pending: ArraySlice<WHATWG.HTML.Event.Stream.Part> = []
            private var isFinished = false

            init(_ chunks: Chunks.AsyncIterator) {
                self.chunks = chunks
            }

            public mutating func next(isolation actor: isolated (any Actor)? = #isolation) async throws(Cerebras.Failure) -> Element? {
                while !isFinished {
                    if let part = pending.popFirst() {
                        guard case .event(let event) = part, let data = event.data else { continue }
                        guard data != "[DONE]" else {
                            isFinished = true
                            break
                        }
                        return try Self.value(data)
                    }
                    let chunk: [Byte]?
                    do {
                        chunk = try await chunks.next(isolation: actor)
                    } catch {
                        isFinished = true
                        throw .unreachable
                    }
                    guard let chunk else {
                        isFinished = true
                        throw .unreadable
                    }
                    pending = ArraySlice(source.receive(chunk.lazy.map(\.bitPattern)))
                }
                return nil
            }

            private static func value(_ data: String) throws(Cerebras.Failure) -> Element {
                let bytes = [UInt8](data.utf8).map(Byte.init(bitPattern:))
                var refusal: Cerebras.ErrorChunkResponse?
                do throws(JSON.Error) {
                    refusal = try Cerebras.ErrorChunkResponse.coder.parse(bytes.span)
                } catch {
                    refusal = nil
                }
                if let refusal {
                    throw .refused(.init(Int(refusal.statusCode)), reason: refusal.error.message)
                }
                do throws(JSON.Error) {
                    return try Element.coder.parse(bytes.span)
                } catch {
                    throw .unreadable
                }
            }
        }

        public func makeAsyncIterator() -> AsyncIterator {
            AsyncIterator(chunks.makeAsyncIterator())
        }
    }

    extension Cerebras.Events {
        static func opened<Transport: HTTP.Transport>(
            _ call: Cerebras.API.Call,
            over transport: Transport
        ) async throws(Cerebras.Failure) -> Self where Transport.Chunks == Chunks {
            let request: HTTP.Router.Request
            do throws(HTTP.Router.Error) {
                request = try Cerebras.API.router.request(for: call)
            } catch {
                throw .unreadable
            }
            let response: HTTP.Message.Response<Chunks>
            do {
                response = try await transport.stream(request)
            } catch {
                throw .unreachable
            }
            guard response.status.isSuccessful else {
                throw await Self.refusal(response)
            }
            guard let content = response.content else { throw .unreadable }
            return Self(content)
        }

        private static func refusal(_ response: HTTP.Message.Response<Chunks>) async -> Cerebras.Failure {
            var content: [Byte] = []
            if let chunks = response.content {
                do {
                    for try await chunk in chunks { content += chunk }
                } catch {
                    content = []
                }
            }
            var reply = HTTP.Router.Response(status: response.status, headers: response.headers, content: content)
            do throws(HTTP.Router.Error) {
                return try Cerebras.Failure.refusal.parse(&reply)
            } catch {
                return .refused(response.status, reason: nil)
            }
        }
    }
#endif
