public import Cerebras_Types

extension Cerebras.Path {
    public struct Public: Sendable {
        package let contract: CerebrasContracts.API
    }
}

extension Cerebras.Path {
    public var `public`: Cerebras.Path.Public { .init(contract: contract) }
}
