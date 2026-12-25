extension Cerebras.Path {
    public struct Public: Sendable {
        let contract: Cerebras.API
        public var v1: Cerebras.Path.Public.V1 { .init(contract: contract) }

        public struct V1: Sendable {
            let contract: Cerebras.API
            public var models: Cerebras.Path.Public.V1.Models { .init(contract: contract) }
            public func model(_ modelId: String) -> Cerebras.Path.Public.V1.Model { .init(contract: contract, modelId: modelId) }

            public struct Models: Sendable {
                let contract: Cerebras.API
                public func get(format: Cerebras.API.Public.V1.Models.Request.GetQueryQuery.Format? = nil) async throws(Cerebras.Failure) -> Cerebras.API.Public.V1.Models.Reply.GetQuery {
                    try await self.contract.`public`.v1.models.get(Cerebras.API.Public.V1.Models.Request.GetQueryQuery(format: format))
                }
            }

            public struct Model: Sendable {
                let contract: Cerebras.API
                let modelId: String
                public func get(format: Cerebras.API.Public.V1.Models.Request.GetModelIdQuery.Format? = nil) async throws(Cerebras.Failure) -> Cerebras.API.Public.V1.Models.Reply.GetModelId {
                    try await self.contract.`public`.v1.models.get(modelId: self.modelId, Cerebras.API.Public.V1.Models.Request.GetModelIdQuery(format: format))
                }
            }
        }
    }
}
