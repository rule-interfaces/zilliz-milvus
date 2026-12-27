public import Zilliz_Milvus_Types

extension Zilliz.Milvus.Path.V2.Vectordb {
    public struct Common: Sendable {
        package let contract: ZillizMilvusContracts.API
    }
}

extension Zilliz.Milvus.Path.V2.Vectordb {
    public var common: Zilliz.Milvus.Path.V2.Vectordb.Common { .init(contract: contract) }
}

extension Zilliz.Milvus.Path.V2.Vectordb.Common {
    public func runAnalyzer(
        text: [String],
        dbName: String? = nil,
        analyzerParams: String? = nil,
        withDetail: Bool? = nil,
        withHash: Bool? = nil,
        collectionName: String? = nil,
        fieldName: String? = nil,
        analyzerNames: [String]? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Common.Reply.RunAnalyzer {
        try await self.contract.v2.vectordb.common.runAnalyzer(
            ZillizMilvusContracts.API.V2.Vectordb.Common.Request.RunAnalyzer(
                text: text,
                dbName: dbName,
                analyzerParams: analyzerParams,
                withDetail: withDetail,
                withHash: withHash,
                collectionName: collectionName,
                fieldName: fieldName,
                analyzerNames: analyzerNames
            )
        )
    }
}
