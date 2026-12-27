public import Zilliz_Milvus_Types

extension Zilliz.Milvus.Path {
    public struct V1: Sendable {
        package let contract: ZillizMilvusContracts.API
    }
}

extension Zilliz.Milvus.Path {
    public var v1: Zilliz.Milvus.Path.V1 { .init(contract: contract) }
}
