public import Cerebras_Types

extension Cerebras.Path.Public {
    public struct V1: Sendable {
        package let contract: CerebrasContracts.API
    }
}

extension Cerebras.Path.Public {
    public var v1: Cerebras.Path.Public.V1 { .init(contract: contract) }
}
