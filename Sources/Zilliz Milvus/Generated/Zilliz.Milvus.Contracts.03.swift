public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ZillizMilvusContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var vector: ZillizMilvusContracts.API.V1.Vector { get }
        }
    }
}

extension ZillizMilvusContracts.API.V1: HTTP.Interface {}
