public import Zilliz_Milvus_Types

extension Zilliz.Milvus.Path.V1 {
    public struct Vector: Sendable {
        package let contract: ZillizMilvusContracts.API
    }
}

extension Zilliz.Milvus.Path.V1 {
    public var vector: Zilliz.Milvus.Path.V1.Vector { .init(contract: contract) }
}

extension Zilliz.Milvus.Path.V1.Vector {
    public func delete(
        collectionName: String,
        id: ZillizMilvusContracts.API.V1.Vector.Request.Delete.Id,
        dbName: String? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V1.Vector.Reply.Delete {
        try await self.contract.v1.vector.delete(ZillizMilvusContracts.API.V1.Vector.Request.Delete(collectionName: collectionName, id: id, dbName: dbName))
    }

    public func insert(
        collectionName: String,
        data: ZillizMilvusContracts.API.V1.Vector.Request.Insert.Data,
        dbName: String? = nil,
        partitionName: String? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V1.Vector.Reply.Insert {
        try await self.contract.v1.vector.insert(ZillizMilvusContracts.API.V1.Vector.Request.Insert(collectionName: collectionName, data: data, dbName: dbName, partitionName: partitionName))
    }

    public func upsert(
        collectionName: String,
        data: ZillizMilvusContracts.API.V1.Vector.Request.Upsert.Data,
        dbName: String? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V1.Vector.Reply.Upsert {
        try await self.contract.v1.vector.upsert(ZillizMilvusContracts.API.V1.Vector.Request.Upsert(collectionName: collectionName, data: data, dbName: dbName))
    }

    public func search(
        collectionName: String,
        vector: [Double],
        dbName: String? = nil,
        partitionNames: [String]? = nil,
        filter: String? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        outputFields: [String]? = nil,
        params: ZillizMilvusContracts.API.V1.Vector.Request.Search.Params? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V1.Vector.Reply.Search {
        try await self.contract.v1.vector.search(
            ZillizMilvusContracts.API.V1.Vector.Request.Search(
                collectionName: collectionName,
                vector: vector,
                dbName: dbName,
                partitionNames: partitionNames,
                filter: filter,
                limit: limit,
                offset: offset,
                outputFields: outputFields,
                params: params
            )
        )
    }

    public func query(
        collectionName: String,
        filter: String,
        dbName: String? = nil,
        partitionNames: [String]? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        outputFields: [String]? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V1.Vector.Reply.Query {
        try await self.contract.v1.vector.query(
            ZillizMilvusContracts.API.V1.Vector.Request.Query(
                collectionName: collectionName,
                filter: filter,
                dbName: dbName,
                partitionNames: partitionNames,
                limit: limit,
                offset: offset,
                outputFields: outputFields
            )
        )
    }

    public func get(
        collectionName: String,
        id: ZillizMilvusContracts.API.V1.Vector.Request.Get.Id,
        dbName: String? = nil,
        partitionNames: [String]? = nil,
        outputFields: [String]? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V1.Vector.Reply.Get {
        try await self.contract.v1.vector.get(
            ZillizMilvusContracts.API.V1.Vector.Request.Get(collectionName: collectionName, id: id, dbName: dbName, partitionNames: partitionNames, outputFields: outputFields)
        )
    }
}
