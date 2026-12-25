public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Cerebras {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var `public`: Cerebras.API.Public { get }
            var v1: Cerebras.API.V1 { get }
        }
    }
}

extension Cerebras.API: HTTP.Interface {}
