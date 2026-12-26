public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CerebrasContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var `public`: CerebrasContracts.API.Public { get }
            var v1: CerebrasContracts.API.V1 { get }
        }
    }
}

extension CerebrasContracts.API: HTTP.Interface {}
