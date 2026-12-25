public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Cerebras.API.Public {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var models: Cerebras.API.Public.V1.Models { get }
        }
    }
}

extension Cerebras.API.Public.V1: HTTP.Interface {}
