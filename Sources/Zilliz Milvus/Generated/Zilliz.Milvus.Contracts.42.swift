public import Zilliz_Milvus_Types

extension Zilliz.Milvus.Path.V2.Vectordb {
    public struct Partitions: Sendable {
        package let contract: ZillizMilvusContracts.API
    }
}

extension Zilliz.Milvus.Path.V2.Vectordb {
    public var partitions: Zilliz.Milvus.Path.V2.Vectordb.Partitions { .init(contract: contract) }
}

extension Zilliz.Milvus.Path.V2.Vectordb.Partitions {
    public func list(
        collectionName: String,
        dbName: String? = nil,
        partitionNames: [String]? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.List {
        try await self.contract.v2.vectordb.partitions.list(
            ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request.List(collectionName: collectionName, dbName: dbName, partitionNames: partitionNames)
        )
    }

    public func create(collectionName: String, partitionName: String, dbName: String? = nil) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.Create {
        try await self.contract.v2.vectordb.partitions.create(
            ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request.Create(collectionName: collectionName, partitionName: partitionName, dbName: dbName)
        )
    }

    public func load(collectionName: String, partitionNames: [String], dbName: String? = nil) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.Load {
        try await self.contract.v2.vectordb.partitions.load(
            ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request.Load(collectionName: collectionName, partitionNames: partitionNames, dbName: dbName)
        )
    }

    public func release(collectionName: String, partitionNames: [String], dbName: String? = nil) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.Release {
        try await self.contract.v2.vectordb.partitions.release(
            ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request.Release(collectionName: collectionName, partitionNames: partitionNames, dbName: dbName)
        )
    }

    public func has(collectionName: String, partitionName: String, dbName: String? = nil) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.Has {
        try await self.contract.v2.vectordb.partitions.has(ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request.Has(collectionName: collectionName, partitionName: partitionName, dbName: dbName))
    }

    public func getStats(collectionName: String, partitionName: String, dbName: String? = nil) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.GetStats {
        try await self.contract.v2.vectordb.partitions.getStats(
            ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request.GetStats(collectionName: collectionName, partitionName: partitionName, dbName: dbName)
        )
    }

    public func drop(collectionName: String, partitionName: String, dbName: String? = nil) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.Drop {
        try await self.contract.v2.vectordb.partitions.drop(ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request.Drop(collectionName: collectionName, partitionName: partitionName, dbName: dbName))
    }
}
