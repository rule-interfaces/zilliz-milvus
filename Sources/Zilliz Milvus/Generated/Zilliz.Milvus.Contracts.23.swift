public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ZillizMilvusContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var vectordb: ZillizMilvusContracts.API.V2.Vectordb { get }
        }
    }
}

extension ZillizMilvusContracts.API.V2: HTTP.Interface {}
