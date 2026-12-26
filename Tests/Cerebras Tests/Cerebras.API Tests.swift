import Byte
import Cerebras
import Cerebras_Test_Support
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Interface
import Interface_Test_Support
import JSON
import Testing

extension Cerebras.API {
    @Suite
    struct Test {
        @Suite
        struct Unit {}

        @Suite
        struct Integration {}
    }
}

extension Cerebras.API.Test.Unit {
    static let chat = Cerebras.API.V1.Chat.Completions.Request.Create(
        messages: [.userMessageRequest(.init(content: .text("What is Generative AI?")))],
        model: "llama3.1-8b"
    )

    static let body = #"{"messages":[{"content":"What is Generative AI?","role":"user"}],"model":"llama3.1-8b"}"#

    static func text(_ content: [Byte]?) -> String {
        Swift::String(decoding: (content ?? []).map(\.bitPattern), as: UTF8.self)
    }

    static func replying(_ status: IETF.RFC.`9110`.Status, _ body: String) -> Cerebras.API {
        Cerebras.API(sending: { _ in
            HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
        })
    }

    @Test
    func `a chat completion is a POST of the request as JSON with its header`() throws {
        let call = Cerebras.API.Call.v1(.chat(.completions(.create(.init(xDelayTime: 0.5), Self.chat))))
        let request = try Cerebras.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/v1/chat/completions")
        #expect(request.headers[.init(unchecked: "X-delay-time")].first?.text == "0.5")
        #expect(request.headers[.contentType].first?.text == "application/json")
        #expect(Self.text(request.content) == Self.body.dropLast() + #","stream":false}"#)
        #expect(try Cerebras.API.Laws.reads(call))
    }

    @Test
    func `a model is a GET of its identifier with the format as a query`() throws {
        let call = Cerebras.API.Call.public(.v1(.models(.getModelId(modelId: "llama3.1-8b", .init(format: .openrouter)))))
        let request = try Cerebras.API.router.request(for: call)

        #expect(request.method == .get)
        #expect(request.target.reference == "/public/v1/models/llama3.1-8b?format=openrouter")
    }

    @Test(
        .timeLimit(.minutes(1)),
        arguments: [
            #"{"message":"no model","type":"invalid_request_error","param":"model","code":"model_not_found"}"#,
            #"{"error":{"message":"no model"}}"#,
            #"{"detail":[{"loc":["body","model"],"msg":"no model","type":"missing"}]}"#,
            #"{"detail":"no model"}"#,
        ]
    )
    func `each shape of error gives its words as the reason`(body: String) async {
        let cerebras = Self.replying(.unprocessableContent, body)

        await #expect(throws: Cerebras.Failure.refused(.unprocessableContent, reason: "no model")) {
            try await cerebras.v1.chat.completions.create(.init(), Self.chat)
        }
    }

    @Test(.timeLimit(.minutes(1)))
    func `each form of the public model list is read as itself`() async throws {
        let openRouter = #"{"data":[{"id":"cerebras/llama3.1-8b","name":"Llama","created":0,"context_length":8192,"max_output_length":8192,"pricing":{"prompt":"0","completion":"0"}}]}"#
        let cerebras = Self.replying(.ok, openRouter)

        let reply = try await cerebras.`public`.v1.models.get(.init(format: .openrouter))

        guard case .openRouterModelsResponse(let list) = reply else {
            Issue.record("read as \(reply)")
            return
        }
        #expect(list.data.map(\.id) == ["cerebras/llama3.1-8b"])
    }
}

extension Cerebras.API.Test.Integration {
    @Test(.timeLimit(.minutes(1)))
    func `a chat completion sent through the answer reaches the fake and its reply comes back`() async throws {
        let chats = Interface::Interface.Recording<Cerebras.API.V1.Chat.Completions.Request.Create>()
        let cerebras = Cerebras.API(sending: Cerebras.API.served(.holding(chats)))

        let reply = try await cerebras.v1.chat.completions.create(.init(), Cerebras.API.Test.Unit.chat)

        guard case .chatCompletion(let completion) = reply else {
            Issue.record("read as \(reply)")
            return
        }
        #expect(completion.choices.first?.message.content == "held")
        #expect(chats.calls == [Cerebras.API.Test.Unit.chat])
    }

    @Test(.timeLimit(.minutes(1)))
    func `the fake refuses a chat without messages and keeps nothing`() async {
        let chats = Interface::Interface.Recording<Cerebras.API.V1.Chat.Completions.Request.Create>()
        let cerebras = Cerebras.API(sending: Cerebras.API.served(.holding(chats)))

        await #expect(throws: Cerebras.Failure.refused(.unprocessableContent, reason: nil)) {
            _ = try await cerebras.v1.chat.completions.create(.init(), .init(messages: [], model: "llama3.1-8b"))
        }
        #expect(chats.isEmpty)
    }
}
