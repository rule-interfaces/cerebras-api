import Byte
import Cerebras
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Testing

extension Cerebras {
    @Suite
    struct Streaming {}
}

extension Cerebras.Streaming {
    static func chunk(_ content: String) -> String {
        #"data: {"id":"a","object":"chat.completion.chunk","created":0,"model":"llama3.1-8b","system_fingerprint":"f","choices":[{"index":0,"delta":{"content":"\#(content)"}}]}"# + "\n\n"
    }

    static func replying(_ status: IETF.RFC.`9110`.Status, _ body: String) -> Cerebras.API {
        Cerebras.API(sending: { _ in
            HTTP.Router.Response(
                status: status,
                headers: [.init(name: .contentType, value: .init(unchecked: "text/event-stream"))],
                content: body.utf8.map(Byte.init(bitPattern:))
            )
        })
    }

    static func content(_ body: String) async throws(Cerebras.Failure) -> [String] {
        let events = try await Self.replying(.ok, body).v1.chat.completions.createStream(.init(), Cerebras.API.Test.Unit.chat)
        var content: [String] = []
        for try await chunk in events {
            content.append(chunk.choices?.first?.delta?.content ?? "")
        }
        return content
    }

    @Test(.timeLimit(.minutes(1)))
    func `the chunks of a stream are read in order up to its end mark`() async throws {
        let body = Self.chunk("Gene") + Self.chunk("rative") + "data: [DONE]\n\n"

        #expect(try await Self.content(body) == ["Gene", "rative"])
    }

    @Test(.timeLimit(.minutes(1)))
    func `a stream that ends without its end mark is cut`() async {
        await #expect(throws: Cerebras.Failure.unreachable) {
            _ = try await Self.content(Self.chunk("Gene"))
        }
    }

    @Test(.timeLimit(.minutes(1)))
    func `an error sent in the stream is a refusal`() async {
        let body = Self.chunk("Gene") + #"data: {"status_code":429,"error":{"message":"too many"}}"# + "\n\n"

        await #expect(throws: Cerebras.Failure.refused(.init(429), reason: "too many")) {
            _ = try await Self.content(body)
        }
    }

    @Test(.timeLimit(.minutes(1)))
    func `a refusal before the stream gives its status and words`() async {
        await #expect(throws: Cerebras.Failure.refused(.unauthorized, reason: "no key")) {
            _ = try await Self.replying(.unauthorized, #"{"message":"no key"}"#).v1.chat.completions.createStream(.init(), Cerebras.API.Test.Unit.chat)
        }
    }

    @Test(.timeLimit(.minutes(1)))
    func `a streamed chat completion asks for a stream`() async throws {
        let cerebras = Cerebras.API(sending: { request in
            let body = Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
            return HTTP.Router.Response(
                status: body.contains(#""stream":true"#) ? .ok : .badRequest,
                headers: [.init(name: .contentType, value: .init(unchecked: "text/event-stream"))],
                content: "data: [DONE]\n\n".utf8.map(Byte.init(bitPattern:))
            )
        })
        var count = 0
        for try await _ in try await cerebras.v1.chat.completions.createStream(.init(), Cerebras.API.Test.Unit.chat) { count += 1 }

        #expect(count == 0)
    }
}
