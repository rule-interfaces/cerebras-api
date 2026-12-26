public import Cerebras_Types

extension Cerebras {
    public struct Path: Sendable {
        package let contract: CerebrasContracts.API

        public init(_ api: CerebrasContracts.API) { contract = api }
    }
}
