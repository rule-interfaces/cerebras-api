public import Cerebras_Types

extension Cerebras.Path.Public.V1 {
    public struct Model: Sendable {
        package let contract: CerebrasContracts.API
        package let modelId: String
    }
}

extension Cerebras.Path.Public.V1 {
    public func model(_ modelId: String) -> Cerebras.Path.Public.V1.Model { .init(contract: contract, modelId: modelId) }
}

extension Cerebras.Path.Public.V1.Model {
    public func get(format: CerebrasContracts.API.Public.V1.Models.Request.GetModelIdQuery.Format? = nil) async throws(Cerebras.Failure) -> CerebrasContracts.API.Public.V1.Models.Reply.GetModelId {
        try await self.contract.`public`.v1.models.get(modelId: self.modelId, CerebrasContracts.API.Public.V1.Models.Request.GetModelIdQuery(format: format))
    }
}
