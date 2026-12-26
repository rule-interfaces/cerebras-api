public import Cerebras_Types

extension Cerebras.Path.V1 {
    public struct Models: Sendable {
        package let contract: CerebrasContracts.API
    }
}

extension Cerebras.Path.V1 {
    public var models: Cerebras.Path.V1.Models { .init(contract: contract) }
}

extension Cerebras.Path.V1.Models {
    public func get(format: CerebrasContracts.API.V1.Models.Request.GetQuery.Format? = nil) async throws(Cerebras.Failure) -> CerebrasContracts.API.V1.Models.Reply.GetQuery {
        try await self.contract.v1.models.get(CerebrasContracts.API.V1.Models.Request.GetQuery(format: format))
    }
}
