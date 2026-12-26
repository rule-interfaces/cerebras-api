#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cerebras
    import Cerebras_HTTP_Client
    import HTTP
    import HTTP_Client
    import IETF_RFC_6750
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `Client with the token`() throws {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .init(202), headers: [], content: [])
            }
            let token: IETF.RFC.`6750`.Bearer = try .parse(from: "Bearer secret")
            // The client is a value of closures and texts: the origin, the Accept header and the
            // bearer header each build theirs once.
            Self.record("Cerebras.client(token:over:)", expected: 13) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Cerebras.client(token: token, over: network))
                } catch {}
            }
        }
    }
#endif
