extension Cerebras {
    public struct Path: Sendable {
        let contract: Cerebras.API
        public var `public`: Cerebras.Path.Public { .init(contract: contract) }
        public var v1: Cerebras.Path.V1 { .init(contract: contract) }

        public init(_ api: Cerebras.API) { contract = api }
    }
}
