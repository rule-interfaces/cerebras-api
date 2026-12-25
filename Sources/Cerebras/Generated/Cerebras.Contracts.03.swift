public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Cerebras.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Public: Public.Interface, Sendable {
        public protocol Interface {
            var v1: Cerebras.API.Public.V1 { get }
        }
    }
}

extension Cerebras.API.Public: HTTP.Interface {}
