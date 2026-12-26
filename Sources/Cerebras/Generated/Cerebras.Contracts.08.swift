public import Cerebras_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension CerebrasContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TcpWarming: TcpWarming.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Cerebras.Failure) -> JSON
        }
    }
}

extension CerebrasContracts.API.V1.TcpWarming: HTTP.Interface {}

extension CerebrasContracts.API.V1.TcpWarming.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/tcp_warming"
    }
}
