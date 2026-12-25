public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Cerebras.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var chat: Cerebras.API.V1.Chat { get }
            var completions: Cerebras.API.V1.Completions { get }
            var models: Cerebras.API.V1.Models { get }
            var tcpWarming: Cerebras.API.V1.TcpWarming { get }
        }
    }
}

extension Cerebras.API.V1: HTTP.Interface {}
