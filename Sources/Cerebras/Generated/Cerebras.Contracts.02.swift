public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CerebrasContracts.API.Public {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var models: CerebrasContracts.API.Public.V1.Models { get }
        }
    }
}

extension CerebrasContracts.API.Public.V1: HTTP.Interface {}
