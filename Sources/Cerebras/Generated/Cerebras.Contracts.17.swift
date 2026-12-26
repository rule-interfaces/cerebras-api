public import Cerebras_Types

extension Cerebras.Path.V1 {
    public struct Chat: Sendable {
        package let contract: CerebrasContracts.API
    }
}

extension Cerebras.Path.V1 {
    public var chat: Cerebras.Path.V1.Chat { .init(contract: contract) }
}
