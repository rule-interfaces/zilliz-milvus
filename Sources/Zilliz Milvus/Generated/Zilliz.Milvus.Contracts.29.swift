public import Zilliz_Milvus_Types

extension Zilliz.Milvus.Path {
    public struct V2: Sendable {
        package let contract: ZillizMilvusContracts.API
    }
}

extension Zilliz.Milvus.Path {
    public var v2: Zilliz.Milvus.Path.V2 { .init(contract: contract) }
}
