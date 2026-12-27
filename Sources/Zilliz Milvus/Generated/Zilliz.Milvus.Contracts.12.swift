public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ZillizMilvusContracts.API.V2.Vectordb {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jobs: Jobs.Interface, Sendable {
        public protocol Interface {
            var externalCollection: ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection { get }
            var `import`: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import { get }
            var snapshot: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot { get }
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs: HTTP.Interface {}
