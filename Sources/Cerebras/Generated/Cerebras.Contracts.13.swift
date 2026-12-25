public import JSON

extension Cerebras.Path {
    public struct V1: Sendable {
        let contract: Cerebras.API
        public var chat: Cerebras.Path.V1.Chat { .init(contract: contract) }
        public var completions: Cerebras.Path.V1.Completions { .init(contract: contract) }
        public var models: Cerebras.Path.V1.Models { .init(contract: contract) }
        public var tcpWarming: Cerebras.Path.V1.TcpWarming { .init(contract: contract) }
        public func model(_ modelId: String) -> Cerebras.Path.V1.Model { .init(contract: contract, modelId: modelId) }

        public struct Chat: Sendable {
            let contract: Cerebras.API
            public var completions: Cerebras.Path.V1.Chat.Completions { .init(contract: contract) }

            public struct Completions: Sendable {
                let contract: Cerebras.API
                public func create(
                    _ headers: Cerebras.API.V1.Chat.Completions.Request.CreateHeaders,
                    _ request: Cerebras.API.V1.Chat.Completions.Request.Create
                ) async throws(Cerebras.Failure) -> Cerebras.CreateChatCompletionResponse { try await self.contract.v1.chat.completions.create(headers, request) }
            }
        }

        public struct Completions: Sendable {
            let contract: Cerebras.API
            public func create(
                _ headers: Cerebras.API.V1.Completions.Request.CreateHeaders,
                _ request: Cerebras.API.V1.Completions.Request.Create
            ) async throws(Cerebras.Failure) -> Cerebras.CreateCompletionResponse { try await self.contract.v1.completions.create(headers, request) }
        }

        public struct Models: Sendable {
            let contract: Cerebras.API
            public func get(format: Cerebras.API.V1.Models.Request.GetQueryQuery.Format? = nil) async throws(Cerebras.Failure) -> Cerebras.API.V1.Models.Reply.GetQuery {
                try await self.contract.v1.models.get(Cerebras.API.V1.Models.Request.GetQueryQuery(format: format))
            }
        }

        public struct TcpWarming: Sendable {
            let contract: Cerebras.API
            public func get() async throws(Cerebras.Failure) -> JSON { try await self.contract.v1.tcpWarming.get() }
        }

        public struct Model: Sendable {
            let contract: Cerebras.API
            let modelId: String
            public func get(format: Cerebras.API.V1.Models.Request.GetModelIdQuery.Format? = nil) async throws(Cerebras.Failure) -> Cerebras.API.V1.Models.Reply.GetModelId {
                try await self.contract.v1.models.get(modelId: self.modelId, Cerebras.API.V1.Models.Request.GetModelIdQuery(format: format))
            }
        }
    }
}
