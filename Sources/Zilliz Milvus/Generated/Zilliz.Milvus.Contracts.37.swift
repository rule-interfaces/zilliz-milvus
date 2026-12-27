public import Zilliz_Milvus_Types

extension Zilliz.Milvus.Path.V2.Vectordb.Jobs {
    public struct ExternalCollection: Sendable {
        package let contract: ZillizMilvusContracts.API
    }
}

extension Zilliz.Milvus.Path.V2.Vectordb.Jobs {
    public var externalCollection: Zilliz.Milvus.Path.V2.Vectordb.Jobs.ExternalCollection { .init(contract: contract) }
}

extension Zilliz.Milvus.Path.V2.Vectordb.Jobs.ExternalCollection {
    public func refresh(
        collectionName: String,
        dbName: String? = nil,
        externalSource: String? = nil,
        externalSpec: String? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.Refresh {
        try await self.contract.v2.vectordb.jobs.externalCollection.refresh(
            ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Request.Refresh(collectionName: collectionName, dbName: dbName, externalSource: externalSource, externalSpec: externalSpec)
        )
    }

    public func describe(jobId: Int64) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.Describe {
        try await self.contract.v2.vectordb.jobs.externalCollection.describe(ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Request.Describe(jobId: jobId))
    }

    public func list(dbName: String? = nil, collectionName: String? = nil) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.List {
        try await self.contract.v2.vectordb.jobs.externalCollection.list(ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Request.List(dbName: dbName, collectionName: collectionName))
    }
}
