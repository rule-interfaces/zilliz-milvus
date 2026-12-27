public import Zilliz_Milvus_Types

extension Zilliz.Milvus.Path.V2 {
    public struct Vectordb: Sendable {
        package let contract: ZillizMilvusContracts.API
    }
}

extension Zilliz.Milvus.Path.V2 {
    public var vectordb: Zilliz.Milvus.Path.V2.Vectordb { .init(contract: contract) }
}
