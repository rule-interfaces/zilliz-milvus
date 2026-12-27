public import Zilliz_Milvus_Types

extension Zilliz.Milvus.Path.V2.Vectordb {
    public struct Indexes: Sendable {
        package let contract: ZillizMilvusContracts.API
    }
}

extension Zilliz.Milvus.Path.V2.Vectordb {
    public var indexes: Zilliz.Milvus.Path.V2.Vectordb.Indexes { .init(contract: contract) }
}

extension Zilliz.Milvus.Path.V2.Vectordb.Indexes {
    public func create(
        collectionName: String,
        indexParams: [ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.Create.IndexParams],
        dbName: String? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.Create {
        try await self.contract.v2.vectordb.indexes.create(ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.Create(collectionName: collectionName, indexParams: indexParams, dbName: dbName))
    }

    public func describe(
        collectionName: String,
        indexName: String,
        dbName: String? = nil,
        timestamp: Int64? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.Describe {
        try await self.contract.v2.vectordb.indexes.describe(
            ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.Describe(collectionName: collectionName, indexName: indexName, dbName: dbName, timestamp: timestamp)
        )
    }

    public func alterProperties(
        collectionName: String,
        indexName: String,
        dbName: String? = nil,
        properties: ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.AlterProperties.Properties? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.AlterProperties {
        try await self.contract.v2.vectordb.indexes.alterProperties(
            ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.AlterProperties(collectionName: collectionName, indexName: indexName, dbName: dbName, properties: properties)
        )
    }

    public func dropProperties(
        collectionName: String,
        indexName: String,
        dbName: String? = nil,
        propertyKeys: [ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.DropProperties.PropertyKeys]? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.DropProperties {
        try await self.contract.v2.vectordb.indexes.dropProperties(
            ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.DropProperties(collectionName: collectionName, indexName: indexName, dbName: dbName, propertyKeys: propertyKeys)
        )
    }

    public func drop(
        collectionName: String,
        indexName: String,
        dbName: String? = nil,
        timestamp: Int64? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.Drop {
        try await self.contract.v2.vectordb.indexes.drop(
            ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.Drop(collectionName: collectionName, indexName: indexName, dbName: dbName, timestamp: timestamp)
        )
    }

    public func list(collectionName: String, dbName: String? = nil, partitionNames: [String]? = nil) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.List {
        try await self.contract.v2.vectordb.indexes.list(ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.List(collectionName: collectionName, dbName: dbName, partitionNames: partitionNames))
    }
}
