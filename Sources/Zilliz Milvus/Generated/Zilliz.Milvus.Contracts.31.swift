public import JSON
public import Zilliz_Milvus_Types

extension Zilliz.Milvus.Path.V2.Vectordb {
    public struct Entities: Sendable {
        package let contract: ZillizMilvusContracts.API
    }
}

extension Zilliz.Milvus.Path.V2.Vectordb {
    public var entities: Zilliz.Milvus.Path.V2.Vectordb.Entities { .init(contract: contract) }
}

extension Zilliz.Milvus.Path.V2.Vectordb.Entities {
    public func delete(
        collectionName: String,
        filter: String,
        dbName: String? = nil,
        partitionName: String? = nil,
        exprParams: JSON? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Delete {
        try await self.contract.v2.vectordb.entities.delete(
            ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Delete(collectionName: collectionName, filter: filter, dbName: dbName, partitionName: partitionName, exprParams: exprParams)
        )
    }

    public func insert(
        collectionName: String,
        dbName: String? = nil,
        data: [JSON]? = nil,
        partitionName: String? = nil,
        partialUpdate: Bool? = nil,
        fieldOps: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Insert.FieldOps]? = nil,
        writeCondition: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Insert.WriteCondition? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Insert {
        try await self.contract.v2.vectordb.entities.insert(
            ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Insert(
                collectionName: collectionName,
                dbName: dbName,
                data: data,
                partitionName: partitionName,
                partialUpdate: partialUpdate,
                fieldOps: fieldOps,
                writeCondition: writeCondition
            )
        )
    }

    public func upsert(
        collectionName: String,
        dbName: String? = nil,
        partitionName: String? = nil,
        data: [JSON]? = nil,
        partialUpdate: Bool? = nil,
        fieldOps: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Upsert.FieldOps]? = nil,
        writeCondition: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Upsert.WriteCondition? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Upsert {
        try await self.contract.v2.vectordb.entities.upsert(
            ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Upsert(
                collectionName: collectionName,
                dbName: dbName,
                partitionName: partitionName,
                data: data,
                partialUpdate: partialUpdate,
                fieldOps: fieldOps,
                writeCondition: writeCondition
            )
        )
    }

    public func query(
        _ headers: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.QueryHeaders,
        _ request: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Query
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Query {
        try await self.contract.v2.vectordb.entities.query(headers, request)
    }

    public func search(
        _ headers: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.SearchHeaders,
        _ request: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Search {
        try await self.contract.v2.vectordb.entities.search(headers, request)
    }

    public func hybridSearch(
        _ headers: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearchHeaders,
        _ request: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.HybridSearch {
        try await self.contract.v2.vectordb.entities.hybridSearch(headers, request)
    }

    public func get(
        _ headers: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.GetHeaders,
        _ request: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Get
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Get {
        try await self.contract.v2.vectordb.entities.get(headers, request)
    }
}
