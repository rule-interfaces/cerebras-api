public import Cerebras_Types

extension Cerebras.Path.Public.V1 {
    public struct Models: Sendable {
        package let contract: CerebrasContracts.API
    }
}

extension Cerebras.Path.Public.V1 {
    public var models: Cerebras.Path.Public.V1.Models { .init(contract: contract) }
}

extension Cerebras.Path.Public.V1.Models {
    public func get(format: CerebrasContracts.API.Public.V1.Models.Request.GetQuery.Format? = nil) async throws(Cerebras.Failure) -> CerebrasContracts.API.Public.V1.Models.Reply.GetQuery {
        try await self.contract.`public`.v1.models.get(CerebrasContracts.API.Public.V1.Models.Request.GetQuery(format: format))
    }
}
