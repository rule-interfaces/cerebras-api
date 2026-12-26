public import Cerebras_Types

extension Cerebras.Path {
    public struct V1: Sendable {
        package let contract: CerebrasContracts.API
    }
}

extension Cerebras.Path {
    public var v1: Cerebras.Path.V1 { .init(contract: contract) }
}
