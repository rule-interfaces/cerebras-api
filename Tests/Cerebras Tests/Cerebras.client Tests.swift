#if HTTPClient
    import Byte
    import Cerebras
    import Cerebras_HTTP_Client
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_6750
    import IETF_RFC_9110
    import Synchronization
    import Standard_Library_Extensions_Test_Support
    import Testing

    extension Cerebras {
        @Suite
        struct Client {}
    }

    extension Cerebras.Client {
        @Test(.hang)
        func `the client sends to Cerebras's origin with the bearer token`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return .init(status: .ok, headers: [], content: #"{"data":[{"id":"llama3.1-8b","object":"model"}],"object":"list"}"#.utf8.map(Byte.init(bitPattern:)))
            }
            let cerebras = Cerebras.API(over: try Cerebras.client(token: try .parse(from: "Bearer secret"), over: network))

            _ = try await cerebras.v1.models.get(.init())

            let request = try #require(asked.withLock { $0.first })
            #expect(request.target.reference == "https://api.cerebras.ai/v1/models")
            #expect(request.headers[.authorization].first?.text == "Bearer secret")
            #expect(request.headers[.init(unchecked: "Accept")].first?.text == "application/json")
        }
    }
#endif
