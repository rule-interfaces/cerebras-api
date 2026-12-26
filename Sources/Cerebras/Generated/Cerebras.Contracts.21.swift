public import Cerebras_Types
public import JSON

extension Cerebras.Path.V1 {
    public struct TcpWarming: Sendable {
        package let contract: CerebrasContracts.API
    }
}

extension Cerebras.Path.V1 {
    public var tcpWarming: Cerebras.Path.V1.TcpWarming { .init(contract: contract) }
}

extension Cerebras.Path.V1.TcpWarming {
    public func get() async throws(Cerebras.Failure) -> JSON { try await self.contract.v1.tcpWarming.get() }
}
