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
        collectionName: String,
        dbName: String? = nil,
        filter: String? = nil,
        outputFields: [String]? = nil,
        partitionNames: [String]? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        exprParams: JSON? = nil,
        consistencyLevel: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Query.ConsistencyLevel? = nil,
        orderByFields: [String]? = nil,
        groupByFields: [String]? = nil,
        acceptTypeFloatVectorEncoding: Zilliz.Milvus.Change<ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.QueryHeaders.Values.AcceptTypeFloatVectorEncoding>? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Query {
        try await self.contract.v2.vectordb.entities.query(
            ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.QueryHeaders(acceptTypeFloatVectorEncoding: acceptTypeFloatVectorEncoding),
            ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Query(
                collectionName: collectionName,
                dbName: dbName,
                filter: filter,
                outputFields: outputFields,
                partitionNames: partitionNames,
                limit: limit,
                offset: offset,
                exprParams: exprParams,
                consistencyLevel: consistencyLevel,
                orderByFields: orderByFields,
                groupByFields: groupByFields
            )
        )
    }

    public func search(
        collectionName: String,
        dbName: String? = nil,
        data: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.Data]? = nil,
        ids: [JSON]? = nil,
        annsField: String? = nil,
        filter: String? = nil,
        groupingField: String? = nil,
        groupSize: Int64? = nil,
        strictGroupSize: Bool? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        outputFields: [String]? = nil,
        searchParams: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.SearchParams? = nil,
        partitionNames: [String]? = nil,
        consistencyLevel: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.ConsistencyLevel? = nil,
        exprParams: JSON? = nil,
        functionScore: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.FunctionScore? = nil,
        params: JSON? = nil,
        functionChains: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.FunctionChains]? = nil,
        searchAggregation: Zilliz.Milvus.SearchAggregationRequest? = nil,
        orderByFields: [String]? = nil,
        acceptTypeFloatVectorEncoding: Zilliz.Milvus.Change<ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.SearchHeaders.Values.AcceptTypeFloatVectorEncoding>? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Search {
        try await self.contract.v2.vectordb.entities.search(
            ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.SearchHeaders(acceptTypeFloatVectorEncoding: acceptTypeFloatVectorEncoding),
            ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search(
                collectionName: collectionName,
                dbName: dbName,
                data: data,
                ids: ids,
                annsField: annsField,
                filter: filter,
                groupingField: groupingField,
                groupSize: groupSize,
                strictGroupSize: strictGroupSize,
                limit: limit,
                offset: offset,
                outputFields: outputFields,
                searchParams: searchParams,
                partitionNames: partitionNames,
                consistencyLevel: consistencyLevel,
                exprParams: exprParams,
                functionScore: functionScore,
                params: params,
                functionChains: functionChains,
                searchAggregation: searchAggregation,
                orderByFields: orderByFields
            )
        )
    }

    public func hybridSearch(
        collectionName: String,
        search: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Search],
        dbName: String? = nil,
        partitionNames: [String]? = nil,
        rerank: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Rerank? = nil,
        limit: Int64? = nil,
        groupSize: Int64? = nil,
        strictGroupSize: Bool? = nil,
        outputFields: [String]? = nil,
        consistencyLevel: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.ConsistencyLevel? = nil,
        functionScore: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.FunctionScore? = nil,
        offset: Int64? = nil,
        groupingField: String? = nil,
        functionChains: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.FunctionChains]? = nil,
        acceptTypeFloatVectorEncoding: Zilliz.Milvus.Change<ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearchHeaders.Values.AcceptTypeFloatVectorEncoding>? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.HybridSearch {
        try await self.contract.v2.vectordb.entities.hybridSearch(
            ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearchHeaders(acceptTypeFloatVectorEncoding: acceptTypeFloatVectorEncoding),
            ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch(
                collectionName: collectionName,
                search: search,
                dbName: dbName,
                partitionNames: partitionNames,
                rerank: rerank,
                limit: limit,
                groupSize: groupSize,
                strictGroupSize: strictGroupSize,
                outputFields: outputFields,
                consistencyLevel: consistencyLevel,
                functionScore: functionScore,
                offset: offset,
                groupingField: groupingField,
                functionChains: functionChains
            )
        )
    }

    public func get(
        collectionName: String,
        id: [String: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Get.Id],
        dbName: String? = nil,
        outputFields: [String]? = nil,
        partitionNames: [String]? = nil,
        consistencyLevel: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Get.ConsistencyLevel? = nil,
        partitionName: String? = nil,
        acceptTypeFloatVectorEncoding: Zilliz.Milvus.Change<ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.GetHeaders.Values.AcceptTypeFloatVectorEncoding>? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Get {
        try await self.contract.v2.vectordb.entities.get(
            ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.GetHeaders(acceptTypeFloatVectorEncoding: acceptTypeFloatVectorEncoding),
            ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Get(
                collectionName: collectionName,
                id: id,
                dbName: dbName,
                outputFields: outputFields,
                partitionNames: partitionNames,
                consistencyLevel: consistencyLevel,
                partitionName: partitionName
            )
        )
    }
}
