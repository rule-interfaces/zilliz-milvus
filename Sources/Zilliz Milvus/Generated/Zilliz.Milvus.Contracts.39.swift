public import Zilliz_Milvus_Types

extension Zilliz.Milvus.Path.V2.Vectordb.Jobs {
    public struct Snapshot: Sendable {
        package let contract: ZillizMilvusContracts.API
    }
}

extension Zilliz.Milvus.Path.V2.Vectordb.Jobs {
    public var snapshot: Zilliz.Milvus.Path.V2.Vectordb.Jobs.Snapshot { .init(contract: contract) }
}

extension Zilliz.Milvus.Path.V2.Vectordb.Jobs.Snapshot {
    public func describe(jobId: String) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.Describe {
        try await self.contract.v2.vectordb.jobs.snapshot.describe(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Request.Describe(jobId: jobId))
    }

    public func export(
        collectionName: String,
        snapshotName: String,
        targetS3Path: String,
        dbName: String? = nil,
        externalSpec: String? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.Export {
        try await self.contract.v2.vectordb.jobs.snapshot.export(
            ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Request.Export(
                collectionName: collectionName,
                snapshotName: snapshotName,
                targetS3Path: targetS3Path,
                dbName: dbName,
                externalSpec: externalSpec
            )
        )
    }

    public func list(dbName: String? = nil, collectionName: String? = nil) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.List {
        try await self.contract.v2.vectordb.jobs.snapshot.list(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Request.List(dbName: dbName, collectionName: collectionName))
    }

    public func restoreExternal(
        targetCollectionName: String,
        snapshotMetadataUri: String,
        dbName: String? = nil,
        externalSpec: String? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.RestoreExternal {
        try await self.contract.v2.vectordb.jobs.snapshot.restoreExternal(
            ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Request.RestoreExternal(
                targetCollectionName: targetCollectionName,
                snapshotMetadataUri: snapshotMetadataUri,
                dbName: dbName,
                externalSpec: externalSpec
            )
        )
    }
}
