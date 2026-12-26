public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CerebrasContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chat: Chat.Interface, Sendable {
        public protocol Interface {
            var completions: CerebrasContracts.API.V1.Chat.Completions { get }
        }
    }
}

extension CerebrasContracts.API.V1.Chat: HTTP.Interface {}
