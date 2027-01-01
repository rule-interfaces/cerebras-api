import Async_Sequence
public import Cerebras
public import Interface_Test_Support
import JSON

extension Cerebras.API {
    public static func holding(
        _ chats: Interface::Interface.Recording<Cerebras.API.V1.Chat.Completions.Request.Create>,
        completions: Interface::Interface.Recording<Cerebras.API.V1.Completions.Request.Create> = .init()
    ) -> Self {
        Self(
            public: Cerebras.API.Public(
                v1: Cerebras.API.Public.V1(
                    models: Cerebras.API.Public.V1.Models(
                        getQuery: { _ throws(Cerebras.Failure) in .publicModelsListResponse(.init(data: [])) },
                        getModelId: { _ throws(Cerebras.Failure) in throw .refused(.notFound, reason: nil) }
                    )
                )
            ),
            v1: Cerebras.API.V1(
                chat: Cerebras.API.V1.Chat(
                    completions: Cerebras.API.V1.Chat.Completions(
                        createStream: { input throws(Cerebras.Failure) in
                            guard !input.request.messages.isEmpty else { throw .refused(.unprocessableContent, reason: nil) }
                            chats.record(input.request)
                            return Async.Sequence.Witness([])
                        },
                        create: { input throws(Cerebras.Failure) in
                            guard !input.request.messages.isEmpty else { throw .refused(.unprocessableContent, reason: nil) }
                            chats.record(input.request)
                            let message = Cerebras.ChatCompletionResponseMessage(role: .assistant, content: "held")
                            return .chatCompletion(
                                .init(
                                    choices: [.init(index: 0, message: message, finishReason: .stop)],
                                    created: 0,
                                    id: "held",
                                    model: input.request.model,
                                    systemFingerprint: "held"
                                )
                            )
                        }
                    )
                ),
                completions: Cerebras.API.V1.Completions(
                    createStream: { input throws(Cerebras.Failure) in
                        completions.record(input.request)
                        return Async.Sequence.Witness([])
                    },
                    create: { input throws(Cerebras.Failure) in
                        completions.record(input.request)
                        return .textCompletion(.init(choices: [.init(index: 0, text: "held")], created: 0, id: "held", model: input.request.model, systemFingerprint: "held"))
                    }
                ),
                models: Cerebras.API.V1.Models(
                    getQuery: { _ throws(Cerebras.Failure) in .modelMetadataList(.init(data: [.init(id: "held")])) },
                    getModelId: { input throws(Cerebras.Failure) in .modelMetadata(.init(id: input.modelId)) }
                ),
                tcpWarming: Cerebras.API.V1.TcpWarming(get: { _ throws(Cerebras.Failure) in .object([]) })
            )
        )
    }

    public static func served(_ api: Cerebras.API) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
        { request in await HTTP.answer(request, with: api) }
    }
}
