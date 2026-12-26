public import Cerebras_Types
public import HTTP
public import HTTP_Router_Stream

extension Cerebras.Path.V1 {
    public struct Completions: Sendable {
        package let contract: CerebrasContracts.API
    }
}

extension Cerebras.Path.V1 {
    public var completions: Cerebras.Path.V1.Completions { .init(contract: contract) }
}

extension Cerebras.Path.V1.Completions {
    public func create(
        _ headers: CerebrasContracts.API.V1.Completions.Request.CreateHeaders,
        _ request: CerebrasContracts.API.V1.Completions.Request.Create
    ) async throws(Cerebras.Failure) -> Cerebras.CreateCompletionResponse {
        try await self.contract.v1.completions.create(headers, request)
    }

    public func createStream(
        _ headers: CerebrasContracts.API.V1.Completions.Request.CreateHeaders,
        _ request: CerebrasContracts.API.V1.Completions.Request.Create
    ) async throws(Cerebras.Failure) -> HTTP.Stream<Cerebras.CompletionResponse, Cerebras.Failure> {
        try await self.contract.v1.completions.createStream(headers, request)
    }
}
