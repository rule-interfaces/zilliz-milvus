public import Zilliz_Milvus_Types

extension Zilliz.Milvus {
    public struct Path: Sendable {
        package let contract: ZillizMilvusContracts.API

        public init(_ api: ZillizMilvusContracts.API) { contract = api }
    }
}
