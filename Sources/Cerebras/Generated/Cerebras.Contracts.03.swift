public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CerebrasContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Public: Public.Interface, Sendable {
        public protocol Interface {
            var v1: CerebrasContracts.API.Public.V1 { get }
        }
    }
}

extension CerebrasContracts.API.Public: HTTP.Interface {}
