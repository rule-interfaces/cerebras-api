public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CerebrasContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var chat: CerebrasContracts.API.V1.Chat { get }
            var completions: CerebrasContracts.API.V1.Completions { get }
            var models: CerebrasContracts.API.V1.Models { get }
            var tcpWarming: CerebrasContracts.API.V1.TcpWarming { get }
        }
    }
}

extension CerebrasContracts.API.V1: HTTP.Interface {}
