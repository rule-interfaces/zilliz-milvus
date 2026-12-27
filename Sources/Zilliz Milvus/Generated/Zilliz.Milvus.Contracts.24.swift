public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ZillizMilvusContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: ZillizMilvusContracts.API.V1 { get }
            var v2: ZillizMilvusContracts.API.V2 { get }
        }
    }
}

extension ZillizMilvusContracts.API: HTTP.Interface {}
