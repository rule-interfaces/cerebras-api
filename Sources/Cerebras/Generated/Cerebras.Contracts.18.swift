public import Cerebras_Types
public import HTTP
public import HTTP_Router_Stream

extension Cerebras.Path.V1.Chat {
    public struct Completions: Sendable {
        package let contract: CerebrasContracts.API
    }
}

extension Cerebras.Path.V1.Chat {
    public var completions: Cerebras.Path.V1.Chat.Completions { .init(contract: contract) }
}

extension Cerebras.Path.V1.Chat.Completions {
    public func create(
        _ headers: CerebrasContracts.API.V1.Chat.Completions.Request.CreateHeaders,
        _ request: CerebrasContracts.API.V1.Chat.Completions.Request.Create
    ) async throws(Cerebras.Failure) -> Cerebras.CreateChatCompletionResponse {
        try await self.contract.v1.chat.completions.create(headers, request)
    }

    public func createStream(
        _ headers: CerebrasContracts.API.V1.Chat.Completions.Request.CreateHeaders,
        _ request: CerebrasContracts.API.V1.Chat.Completions.Request.Create
    ) async throws(Cerebras.Failure) -> HTTP.Stream<Cerebras.ChatChunkResponse, Cerebras.Failure> {
        try await self.contract.v1.chat.completions.createStream(headers, request)
    }
}
