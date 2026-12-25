public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Cerebras.API.V1 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chat: Chat.Interface, Sendable {
        public protocol Interface {
            var completions: Cerebras.API.V1.Chat.Completions { get }
        }
    }
}

extension Cerebras.API.V1.Chat: HTTP.Interface {}
