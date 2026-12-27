public import Zilliz_Milvus_Types

extension Zilliz.Milvus.Path.V2.Vectordb {
    public struct Jobs: Sendable {
        package let contract: ZillizMilvusContracts.API
    }
}

extension Zilliz.Milvus.Path.V2.Vectordb {
    public var jobs: Zilliz.Milvus.Path.V2.Vectordb.Jobs { .init(contract: contract) }
}
