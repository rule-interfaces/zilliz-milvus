import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Zilliz_Milvus_Types

extension ZillizMilvusContracts.API.V2.Vectordb {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Entities: Entities.Interface, Sendable {
        public protocol Interface {
            func delete(_ request: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Delete) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Delete
            func insert(_ request: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Insert) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Insert
            func upsert(_ request: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Upsert) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Upsert
            func query(
                _ headers: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.QueryHeaders,
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Query
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Query
            func search(
                _ headers: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.SearchHeaders,
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Search
            func hybridSearch(
                _ headers: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearchHeaders,
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.HybridSearch
            func get(
                _ headers: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.GetHeaders,
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Get
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Get
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities: HTTP.Interface {}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/entities/delete"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Delete.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Delete.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Insert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/entities/insert"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Insert.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Insert.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Insert.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/entities/upsert"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Upsert.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Upsert.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Upsert.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/entities/query"
        HTTP.Header.record(ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.QueryHeaders.self)
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Query.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Query.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Query.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Search: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/entities/search"
        HTTP.Header.record(ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.SearchHeaders.self)
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Search.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Search.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.HybridSearch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/entities/hybrid_search"
        HTTP.Header.record(ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearchHeaders.self)
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.HybridSearch.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.HybridSearch.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/entities/get"
        HTTP.Header.record(ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.GetHeaders.self)
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Get.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Get.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Get.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities {
    public enum Request {}
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        public var filter: String
        @Named("dbName")
        public var dbName: String?
        @Named("partitionName")
        public var partitionName: String?
        @Named("exprParams")
        public var exprParams: JSON?

        public init(collectionName: String, filter: String, dbName: String? = nil, partitionName: String? = nil, exprParams: JSON? = nil) {
            self.collectionName = collectionName
            self.filter = filter
            self.dbName = dbName
            self.partitionName = partitionName
            self.exprParams = exprParams
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Insert: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("dbName")
        public var dbName: String?
        public var data: [JSON]?
        @Named("partitionName")
        public var partitionName: String?
        @Named("partialUpdate")
        public var partialUpdate: Bool?
        @Named("fieldOps")
        public var fieldOps: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Insert.FieldOps]?
        @Named("writeCondition")
        public var writeCondition: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Insert.WriteCondition?

        public init(
            collectionName: String,
            dbName: String? = nil,
            data: [JSON]? = nil,
            partitionName: String? = nil,
            partialUpdate: Bool? = nil,
            fieldOps: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Insert.FieldOps]? = nil,
            writeCondition: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Insert.WriteCondition? = nil
        ) {
            self.collectionName = collectionName
            self.dbName = dbName
            self.data = data
            self.partitionName = partitionName
            self.partialUpdate = partialUpdate
            self.fieldOps = fieldOps
            self.writeCondition = writeCondition
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("dbName")
        public var dbName: String?
        @Named("partitionName")
        public var partitionName: String?
        public var data: [JSON]?
        @Named("partialUpdate")
        public var partialUpdate: Bool?
        @Named("fieldOps")
        public var fieldOps: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Upsert.FieldOps]?
        @Named("writeCondition")
        public var writeCondition: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Upsert.WriteCondition?

        public init(
            collectionName: String,
            dbName: String? = nil,
            partitionName: String? = nil,
            data: [JSON]? = nil,
            partialUpdate: Bool? = nil,
            fieldOps: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Upsert.FieldOps]? = nil,
            writeCondition: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Upsert.WriteCondition? = nil
        ) {
            self.collectionName = collectionName
            self.dbName = dbName
            self.partitionName = partitionName
            self.data = data
            self.partialUpdate = partialUpdate
            self.fieldOps = fieldOps
            self.writeCondition = writeCondition
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request {
    public struct QueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var acceptTypeFloatVectorEncoding: Zilliz.Milvus.Change<ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.QueryHeaders.Values.AcceptTypeFloatVectorEncoding>?

        public init(acceptTypeFloatVectorEncoding: Zilliz.Milvus.Change<ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.QueryHeaders.Values.AcceptTypeFloatVectorEncoding>? = nil) {
            self.acceptTypeFloatVectorEncoding = acceptTypeFloatVectorEncoding
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("dbName")
        public var dbName: String?
        public var filter: String?
        @Named("outputFields")
        public var outputFields: [String]?
        @Named("partitionNames")
        public var partitionNames: [String]?
        public var limit: Int64?
        public var offset: Int64?
        @Named("exprParams")
        public var exprParams: JSON?
        @Named("consistencyLevel")
        public var consistencyLevel: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Query.ConsistencyLevel?
        @Named("orderByFields")
        public var orderByFields: [String]?
        @Named("groupByFields")
        public var groupByFields: [String]?

        public init(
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
            groupByFields: [String]? = nil
        ) {
            self.collectionName = collectionName
            self.dbName = dbName
            self.filter = filter
            self.outputFields = outputFields
            self.partitionNames = partitionNames
            self.limit = limit
            self.offset = offset
            self.exprParams = exprParams
            self.consistencyLevel = consistencyLevel
            self.orderByFields = orderByFields
            self.groupByFields = groupByFields
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request {
    public struct SearchHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var acceptTypeFloatVectorEncoding: Zilliz.Milvus.Change<ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.SearchHeaders.Values.AcceptTypeFloatVectorEncoding>?

        public init(acceptTypeFloatVectorEncoding: Zilliz.Milvus.Change<ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.SearchHeaders.Values.AcceptTypeFloatVectorEncoding>? = nil) {
            self.acceptTypeFloatVectorEncoding = acceptTypeFloatVectorEncoding
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Search: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("dbName")
        public var dbName: String?
        public var data: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.Data]?
        public var ids: [JSON]?
        @Named("annsField")
        public var annsField: String?
        public var filter: String?
        @Named("groupingField")
        public var groupingField: String?
        @Named("groupSize")
        public var groupSize: Int64?
        @Named("strictGroupSize")
        public var strictGroupSize: Bool?
        public var limit: Int64?
        public var offset: Int64?
        @Named("outputFields")
        public var outputFields: [String]?
        @Named("searchParams")
        public var searchParams: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.SearchParams?
        @Named("partitionNames")
        public var partitionNames: [String]?
        @Named("consistencyLevel")
        public var consistencyLevel: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.ConsistencyLevel?
        @Named("exprParams")
        public var exprParams: JSON?
        @Named("functionScore")
        public var functionScore: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.FunctionScore?
        public var params: JSON?
        @Named("functionChains")
        public var functionChains: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.FunctionChains]?
        @Named("searchAggregation")
        public var searchAggregation: Zilliz.Milvus.SearchAggregationRequest?
        @Named("orderByFields")
        public var orderByFields: [String]?

        public init(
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
            orderByFields: [String]? = nil
        ) {
            self.collectionName = collectionName
            self.dbName = dbName
            self.data = data
            self.ids = ids
            self.annsField = annsField
            self.filter = filter
            self.groupingField = groupingField
            self.groupSize = groupSize
            self.strictGroupSize = strictGroupSize
            self.limit = limit
            self.offset = offset
            self.outputFields = outputFields
            self.searchParams = searchParams
            self.partitionNames = partitionNames
            self.consistencyLevel = consistencyLevel
            self.exprParams = exprParams
            self.functionScore = functionScore
            self.params = params
            self.functionChains = functionChains
            self.searchAggregation = searchAggregation
            self.orderByFields = orderByFields
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request {
    public struct HybridSearchHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var acceptTypeFloatVectorEncoding: Zilliz.Milvus.Change<ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearchHeaders.Values.AcceptTypeFloatVectorEncoding>?

        public init(acceptTypeFloatVectorEncoding: Zilliz.Milvus.Change<ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearchHeaders.Values.AcceptTypeFloatVectorEncoding>? = nil) {
            self.acceptTypeFloatVectorEncoding = acceptTypeFloatVectorEncoding
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HybridSearch: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        public var search: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Search]
        @Named("dbName")
        public var dbName: String?
        @Named("partitionNames")
        public var partitionNames: [String]?
        public var rerank: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Rerank?
        public var limit: Int64?
        @Named("groupSize")
        public var groupSize: Int64?
        @Named("strictGroupSize")
        public var strictGroupSize: Bool?
        @Named("outputFields")
        public var outputFields: [String]?
        @Named("consistencyLevel")
        public var consistencyLevel: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.ConsistencyLevel?
        @Named("functionScore")
        public var functionScore: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.FunctionScore?
        public var offset: Int64?
        @Named("groupingField")
        public var groupingField: String?
        @Named("functionChains")
        public var functionChains: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.FunctionChains]?

        public init(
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
            functionChains: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.FunctionChains]? = nil
        ) {
            self.collectionName = collectionName
            self.search = search
            self.dbName = dbName
            self.partitionNames = partitionNames
            self.rerank = rerank
            self.limit = limit
            self.groupSize = groupSize
            self.strictGroupSize = strictGroupSize
            self.outputFields = outputFields
            self.consistencyLevel = consistencyLevel
            self.functionScore = functionScore
            self.offset = offset
            self.groupingField = groupingField
            self.functionChains = functionChains
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var acceptTypeFloatVectorEncoding: Zilliz.Milvus.Change<ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.GetHeaders.Values.AcceptTypeFloatVectorEncoding>?

        public init(acceptTypeFloatVectorEncoding: Zilliz.Milvus.Change<ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.GetHeaders.Values.AcceptTypeFloatVectorEncoding>? = nil) {
            self.acceptTypeFloatVectorEncoding = acceptTypeFloatVectorEncoding
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        public var id: [String: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Get.Id]
        @Named("dbName")
        public var dbName: String?
        @Named("outputFields")
        public var outputFields: [String]?
        @Named("partitionNames")
        public var partitionNames: [String]?
        @Named("consistencyLevel")
        public var consistencyLevel: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Get.ConsistencyLevel?
        @Named("partitionName")
        public var partitionName: String?

        public init(
            collectionName: String,
            id: [String: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Get.Id],
            dbName: String? = nil,
            outputFields: [String]? = nil,
            partitionNames: [String]? = nil,
            consistencyLevel: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Get.ConsistencyLevel? = nil,
            partitionName: String? = nil
        ) {
            self.collectionName = collectionName
            self.id = id
            self.dbName = dbName
            self.outputFields = outputFields
            self.partitionNames = partitionNames
            self.consistencyLevel = consistencyLevel
            self.partitionName = partitionName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities {
    public enum Reply {}
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var cost: Int64?
        public var data: ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Delete.Data?

        public init(code: Int64? = nil, cost: Int64? = nil, data: ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Delete.Data? = nil) {
            self.code = code
            self.cost = cost
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Insert: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var cost: Int64?
        public var data: ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Insert.Data?

        public init(code: Int64? = nil, cost: Int64? = nil, data: ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Insert.Data? = nil) {
            self.code = code
            self.cost = cost
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var cost: Int64?
        public var data: ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Upsert.Data?
        public var scannedRemoteBytes: Int64?
        public var scannedTotalBytes: Int64?
        public var cacheHitRatio: Double?

        public init(
            code: Int64? = nil,
            cost: Int64? = nil,
            data: ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Upsert.Data? = nil,
            scannedRemoteBytes: Int64? = nil,
            scannedTotalBytes: Int64? = nil,
            cacheHitRatio: Double? = nil
        ) {
            self.code = code
            self.cost = cost
            self.data = data
            self.scannedRemoteBytes = scannedRemoteBytes
            self.scannedTotalBytes = scannedTotalBytes
            self.cacheHitRatio = cacheHitRatio
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var cost: Int64?
        public var data: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Query.Data]?
        public var scannedRemoteBytes: Int64?
        public var scannedTotalBytes: Int64?
        public var cacheHitRatio: Double?

        public init(
            code: Int64? = nil,
            cost: Int64? = nil,
            data: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Query.Data]? = nil,
            scannedRemoteBytes: Int64? = nil,
            scannedTotalBytes: Int64? = nil,
            cacheHitRatio: Double? = nil
        ) {
            self.code = code
            self.cost = cost
            self.data = data
            self.scannedRemoteBytes = scannedRemoteBytes
            self.scannedTotalBytes = scannedTotalBytes
            self.cacheHitRatio = cacheHitRatio
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Search: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var cost: Int64?
        public var data: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Search.Data]?
        public var recalls: [Double]?
        public var topks: [Int64]?
        public var scannedRemoteBytes: Int64?
        public var scannedTotalBytes: Int64?
        public var cacheHitRatio: Double?
        @Named("aggTopks")
        public var aggTopks: [Double]?

        public init(
            code: Int64? = nil,
            cost: Int64? = nil,
            data: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Search.Data]? = nil,
            recalls: [Double]? = nil,
            topks: [Int64]? = nil,
            scannedRemoteBytes: Int64? = nil,
            scannedTotalBytes: Int64? = nil,
            cacheHitRatio: Double? = nil,
            aggTopks: [Double]? = nil
        ) {
            self.code = code
            self.cost = cost
            self.data = data
            self.recalls = recalls
            self.topks = topks
            self.scannedRemoteBytes = scannedRemoteBytes
            self.scannedTotalBytes = scannedTotalBytes
            self.cacheHitRatio = cacheHitRatio
            self.aggTopks = aggTopks
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HybridSearch: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var cost: Int64?
        public var data: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.HybridSearch.Data]?
        public var topks: [Int64]?
        public var scannedRemoteBytes: Int64?
        public var scannedTotalBytes: Int64?
        public var cacheHitRatio: Double?

        public init(
            code: Int64? = nil,
            cost: Int64? = nil,
            data: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.HybridSearch.Data]? = nil,
            topks: [Int64]? = nil,
            scannedRemoteBytes: Int64? = nil,
            scannedTotalBytes: Int64? = nil,
            cacheHitRatio: Double? = nil
        ) {
            self.code = code
            self.cost = cost
            self.data = data
            self.topks = topks
            self.scannedRemoteBytes = scannedRemoteBytes
            self.scannedTotalBytes = scannedTotalBytes
            self.cacheHitRatio = cacheHitRatio
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var cost: Int64?
        public var data: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Get.Data]?
        public var scannedRemoteBytes: Int64?
        public var scannedTotalBytes: Int64?
        public var cacheHitRatio: Double?

        public init(
            code: Int64? = nil,
            cost: Int64? = nil,
            data: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Get.Data]? = nil,
            scannedRemoteBytes: Int64? = nil,
            scannedTotalBytes: Int64? = nil,
            cacheHitRatio: Double? = nil
        ) {
            self.code = code
            self.cost = cost
            self.data = data
            self.scannedRemoteBytes = scannedRemoteBytes
            self.scannedTotalBytes = scannedTotalBytes
            self.cacheHitRatio = cacheHitRatio
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("deleteCount")
        public var deleteCount: Int64?

        public init(deleteCount: Int64? = nil) {
            self.deleteCount = deleteCount
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Insert {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldOps: Hashable, Sendable, JSON.Coded {
        @Named("fieldName")
        public var fieldName: String?
        public var op: String?
        public var path: String?

        public init(fieldName: String? = nil, op: String? = nil, path: String? = nil) {
            self.fieldName = fieldName
            self.op = op
            self.path = path
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Insert {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WriteCondition: Hashable, Sendable, JSON.Coded {
        public var field: String?
        @Named("onMissing")
        public var onMissing: String?
        public var op: String?

        public init(field: String? = nil, onMissing: String? = nil, op: String? = nil) {
            self.field = field
            self.onMissing = onMissing
            self.op = op
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Insert.Data.InsertIds {
    public static var coder: Zilliz.Milvus.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Insert.Data {
    public enum InsertIds: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Insert {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("insertCount")
        public var insertCount: Int64?
        @Named("insertIds")
        public var insertIds: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Insert.Data.InsertIds]?

        public init(insertCount: Int64? = nil, insertIds: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Insert.Data.InsertIds]? = nil) {
            self.insertCount = insertCount
            self.insertIds = insertIds
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Upsert.FieldOps.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REPLACE": .replace
            case "ARRAY_APPEND": .arrayAppend
            case "ARRAY_REMOVE": .arrayRemove
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .replace: "REPLACE"
        case .arrayAppend: "ARRAY_APPEND"
        case .arrayRemove: "ARRAY_REMOVE"
        case .other(let value): value
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Upsert.FieldOps {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case replace
        case arrayAppend
        case arrayRemove
        case other(String)
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Upsert {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldOps: Hashable, Sendable, JSON.Coded {
        @Named("fieldName")
        public var fieldName: String?
        public var op: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Upsert.FieldOps.Op?
        public var path: String?

        public init(fieldName: String? = nil, op: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Upsert.FieldOps.Op? = nil, path: String? = nil) {
            self.fieldName = fieldName
            self.op = op
            self.path = path
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Upsert {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WriteCondition: Hashable, Sendable, JSON.Coded {
        public var field: String?
        @Named("onMissing")
        public var onMissing: String?
        public var op: String?

        public init(field: String? = nil, onMissing: String? = nil, op: String? = nil) {
            self.field = field
            self.onMissing = onMissing
            self.op = op
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Upsert.Data.UpsertIds {
    public static var coder: Zilliz.Milvus.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Upsert.Data {
    public enum UpsertIds: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Upsert {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("upsertCount")
        public var upsertCount: Int64?
        @Named("upsertIds")
        public var upsertIds: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Upsert.Data.UpsertIds]?

        public init(upsertCount: Int64? = nil, upsertIds: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Upsert.Data.UpsertIds]? = nil) {
            self.upsertCount = upsertCount
            self.upsertIds = upsertIds
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.QueryHeaders.Values.AcceptTypeFloatVectorEncoding {
    public var description: String { rawValue }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.QueryHeaders.Values {
    public enum AcceptTypeFloatVectorEncoding: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case array
        case base64
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.QueryHeaders {
    public static var names: [String] { ["Accept-Type-Float-Vector-Encoding"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(acceptTypeFloatVectorEncoding: values.acceptTypeFloatVectorEncoding)
    }

    public var values: Values { .init(acceptTypeFloatVectorEncoding: acceptTypeFloatVectorEncoding) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.QueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Accept-Type-Float-Vector-Encoding")
        public var acceptTypeFloatVectorEncoding: Zilliz.Milvus.Change<ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.QueryHeaders.Values.AcceptTypeFloatVectorEncoding>?

        public init(acceptTypeFloatVectorEncoding: Zilliz.Milvus.Change<ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.QueryHeaders.Values.AcceptTypeFloatVectorEncoding>? = nil) {
            self.acceptTypeFloatVectorEncoding = acceptTypeFloatVectorEncoding
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Query.ConsistencyLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Strong": .strong
            case "Session": .session
            case "Bounded": .bounded
            case "Eventually": .eventually
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .strong: "Strong"
        case .session: "Session"
        case .bounded: "Bounded"
        case .eventually: "Eventually"
        case .other(let value): value
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Query {
    public enum ConsistencyLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strong
        case session
        case bounded
        case eventually
        case other(String)
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Query.Data.Id {
    public static var coder: Zilliz.Milvus.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Query.Data {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Query {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Query.Data.Id?
        public var grp: String?
        @Named("count(*)")
        public var count: Double?
        @Rest
        public var additional: [String: JSON]

        public init(id: ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Query.Data.Id? = nil, grp: String? = nil, count: Double? = nil, additional: [String: JSON] = [:]) {
            self.id = id
            self.grp = grp
            self.count = count
            self.additional = additional
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.SearchHeaders.Values.AcceptTypeFloatVectorEncoding {
    public var description: String { rawValue }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.SearchHeaders.Values {
    public enum AcceptTypeFloatVectorEncoding: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case array
        case base64
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.SearchHeaders {
    public static var names: [String] { ["Accept-Type-Float-Vector-Encoding"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(acceptTypeFloatVectorEncoding: values.acceptTypeFloatVectorEncoding)
    }

    public var values: Values { .init(acceptTypeFloatVectorEncoding: acceptTypeFloatVectorEncoding) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.SearchHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Accept-Type-Float-Vector-Encoding")
        public var acceptTypeFloatVectorEncoding: Zilliz.Milvus.Change<ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.SearchHeaders.Values.AcceptTypeFloatVectorEncoding>?

        public init(acceptTypeFloatVectorEncoding: Zilliz.Milvus.Change<ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.SearchHeaders.Values.AcceptTypeFloatVectorEncoding>? = nil) {
            self.acceptTypeFloatVectorEncoding = acceptTypeFloatVectorEncoding
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.Data {
    public static var coder: Zilliz.Milvus.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Double.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .sparse(try JSON.Dictionary(Double.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Double.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .sparse(let value): try JSON.Dictionary(Double.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.SearchParams.MetricType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "L2": .l2
            case "IP": .ip
            case "COSINE": .cosine
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .l2: "L2"
        case .ip: "IP"
        case .cosine: "COSINE"
        case .other(let value): value
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.SearchParams {
    public enum MetricType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case l2
        case ip
        case cosine
        case other(String)
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.SearchParams {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Params: Hashable, Sendable, JSON.Coded {
        public var radius: Double?
        public var rangeFilter: Double?

        public init(radius: Double? = nil, rangeFilter: Double? = nil) {
            self.radius = radius
            self.rangeFilter = rangeFilter
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.ConsistencyLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Strong": .strong
            case "Eventually": .eventually
            case "Session": .session
            case "Bounded": .bounded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .strong: "Strong"
        case .eventually: "Eventually"
        case .session: "Session"
        case .bounded: "Bounded"
        case .other(let value): value
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.FunctionScore.Functions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BM25": .bm25
            case "TEXTEMBEDDING": .textembedding
            case "RERANK": .rerank
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bm25: "BM25"
        case .textembedding: "TEXTEMBEDDING"
        case .rerank: "RERANK"
        case .other(let value): value
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.FunctionScore.Functions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bm25
        case textembedding
        case rerank
        case other(String)
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.FunctionScore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Functions: Hashable, Sendable, JSON.Coded {
        @Named("inputFieldNames")
        public var inputFieldNames: [String]
        public var name: String
        @Named("outputFieldNames")
        public var outputFieldNames: [String]
        public var type: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.FunctionScore.Functions.TypeValue
        public var description: String?
        public var params: JSON?

        public init(
            inputFieldNames: [String],
            name: String,
            outputFieldNames: [String],
            type: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.FunctionScore.Functions.TypeValue,
            description: String? = nil,
            params: JSON? = nil
        ) {
            self.inputFieldNames = inputFieldNames
            self.name = name
            self.outputFieldNames = outputFieldNames
            self.type = type
            self.description = description
            self.params = params
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.FunctionChains.Ops.Expr {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Args: Hashable, Sendable, JSON.Coded {
        public var column: String?
        public var literal: JSON?

        public init(column: String? = nil, literal: JSON? = nil) {
            self.column = column
            self.literal = literal
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.FunctionChains.Ops {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Expr: Hashable, Sendable, JSON.Coded {
        public var args: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.FunctionChains.Ops.Expr.Args]?
        public var name: String?
        public var params: JSON?

        public init(args: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.FunctionChains.Ops.Expr.Args]? = nil, name: String? = nil, params: JSON? = nil) {
            self.args = args
            self.name = name
            self.params = params
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.FunctionChains {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ops: Hashable, Sendable, JSON.Coded {
        public var expr: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.FunctionChains.Ops.Expr?
        public var inputs: [String]?
        public var op: String?
        public var outputs: [String]?
        public var params: JSON?

        public init(
            expr: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.FunctionChains.Ops.Expr? = nil,
            inputs: [String]? = nil,
            op: String? = nil,
            outputs: [String]? = nil,
            params: JSON? = nil
        ) {
            self.expr = expr
            self.inputs = inputs
            self.op = op
            self.outputs = outputs
            self.params = params
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case list([Double])
        indirect case text(String)
        indirect case sparse([String: Double])
        case other(JSON)
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchParams: Hashable, Sendable, JSON.Coded {
        @Named("metricType")
        public var metricType: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.SearchParams.MetricType?
        public var params: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.SearchParams.Params?

        public init(
            metricType: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.SearchParams.MetricType? = nil,
            params: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.SearchParams.Params? = nil
        ) {
            self.metricType = metricType
            self.params = params
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search {
    public enum ConsistencyLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strong
        case eventually
        case session
        case bounded
        case other(String)
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionScore: Hashable, Sendable, JSON.Coded {
        public var functions: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.FunctionScore.Functions]?
        public var params: JSON?

        public init(functions: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.FunctionScore.Functions]? = nil, params: JSON? = nil) {
            self.functions = functions
            self.params = params
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionChains: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var ops: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.FunctionChains.Ops]?
        public var stage: String?

        public init(name: String? = nil, ops: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.FunctionChains.Ops]? = nil, stage: String? = nil) {
            self.name = name
            self.ops = ops
            self.stage = stage
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Search.Data.Id {
    public static var coder: Zilliz.Milvus.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Search.Data.Buckets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Key: Hashable, Sendable, JSON.Coded {
        @Named("fieldId")
        public var fieldId: Int64?
        @Named("fieldName")
        public var fieldName: String?
        @Rest
        public var additional: [String: JSON]

        public init(fieldId: Int64? = nil, fieldName: String? = nil, additional: [String: JSON] = [:]) {
            self.fieldId = fieldId
            self.fieldName = fieldName
            self.additional = additional
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Search.Data.Buckets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metrics: Hashable, Sendable, JSON.Coded {
        public var avg: Double?
        public var max: Double?
        public var min: Double?
        public var n: Double?
        public var total: Double?

        public init(avg: Double? = nil, max: Double? = nil, min: Double? = nil, n: Double? = nil, total: Double? = nil) {
            self.avg = avg
            self.max = max
            self.min = min
            self.n = n
            self.total = total
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Search.Data {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Search.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Buckets: Hashable, Sendable, JSON.Coded {
        public var count: Double?
        public var hits: [JSON]?
        public var key: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Search.Data.Buckets.Key]?
        public var metrics: ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Search.Data.Buckets.Metrics?
        @Named("subGroups")
        public var subGroups: [JSON]?

        public init(
            count: Double? = nil,
            hits: [JSON]? = nil,
            key: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Search.Data.Buckets.Key]? = nil,
            metrics: ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Search.Data.Buckets.Metrics? = nil,
            subGroups: [JSON]? = nil
        ) {
            self.count = count
            self.hits = hits
            self.key = key
            self.metrics = metrics
            self.subGroups = subGroups
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Search {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Search.Data.Id?
        public var distance: Double?
        public var grp: String?
        public var buckets: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Search.Data.Buckets]?
        @Rest
        public var additional: [String: JSON]

        public init(
            id: ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Search.Data.Id? = nil,
            distance: Double? = nil,
            grp: String? = nil,
            buckets: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Search.Data.Buckets]? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.id = id
            self.distance = distance
            self.grp = grp
            self.buckets = buckets
            self.additional = additional
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearchHeaders.Values.AcceptTypeFloatVectorEncoding {
    public var description: String { rawValue }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearchHeaders.Values {
    public enum AcceptTypeFloatVectorEncoding: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case array
        case base64
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearchHeaders {
    public static var names: [String] { ["Accept-Type-Float-Vector-Encoding"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(acceptTypeFloatVectorEncoding: values.acceptTypeFloatVectorEncoding)
    }

    public var values: Values { .init(acceptTypeFloatVectorEncoding: acceptTypeFloatVectorEncoding) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearchHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Accept-Type-Float-Vector-Encoding")
        public var acceptTypeFloatVectorEncoding: Zilliz.Milvus.Change<ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearchHeaders.Values.AcceptTypeFloatVectorEncoding>?

        public init(acceptTypeFloatVectorEncoding: Zilliz.Milvus.Change<ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearchHeaders.Values.AcceptTypeFloatVectorEncoding>? = nil) {
            self.acceptTypeFloatVectorEncoding = acceptTypeFloatVectorEncoding
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Search.Data {
    public static var coder: Zilliz.Milvus.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Double.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .sparse(try JSON.Dictionary(Double.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Double.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .sparse(let value): try JSON.Dictionary(Double.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Search.MetricType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "L2": .l2
            case "IP": .ip
            case "COSINE": .cosine
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .l2: "L2"
        case .ip: "IP"
        case .cosine: "COSINE"
        case .other(let value): value
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Search.FunctionChains.Ops.Expr {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Args: Hashable, Sendable, JSON.Coded {
        public var column: String?
        public var literal: JSON?

        public init(column: String? = nil, literal: JSON? = nil) {
            self.column = column
            self.literal = literal
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Search.FunctionChains.Ops {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Expr: Hashable, Sendable, JSON.Coded {
        public var args: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Search.FunctionChains.Ops.Expr.Args]?
        public var name: String?
        public var params: JSON?

        public init(args: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Search.FunctionChains.Ops.Expr.Args]? = nil, name: String? = nil, params: JSON? = nil) {
            self.args = args
            self.name = name
            self.params = params
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Search.FunctionChains {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ops: Hashable, Sendable, JSON.Coded {
        public var expr: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Search.FunctionChains.Ops.Expr?
        public var inputs: [String]?
        public var op: String?
        public var outputs: [String]?
        public var params: JSON?

        public init(
            expr: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Search.FunctionChains.Ops.Expr? = nil,
            inputs: [String]? = nil,
            op: String? = nil,
            outputs: [String]? = nil,
            params: JSON? = nil
        ) {
            self.expr = expr
            self.inputs = inputs
            self.op = op
            self.outputs = outputs
            self.params = params
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Search {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case list([Double])
        indirect case text(String)
        indirect case sparse([String: Double])
        case other(JSON)
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Search {
    public enum MetricType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case l2
        case ip
        case cosine
        case other(String)
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Search {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Params: Hashable, Sendable, JSON.Coded {
        public var radius: Double?
        public var rangeFilter: Double?

        public init(radius: Double? = nil, rangeFilter: Double? = nil) {
            self.radius = radius
            self.rangeFilter = rangeFilter
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Search {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionChains: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var ops: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Search.FunctionChains.Ops]?
        public var stage: String?

        public init(name: String? = nil, ops: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Search.FunctionChains.Ops]? = nil, stage: String? = nil) {
            self.name = name
            self.ops = ops
            self.stage = stage
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Rerank.Strategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rrf": .rrf
            case "weighted": .weighted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rrf: "rrf"
        case .weighted: "weighted"
        case .other(let value): value
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Rerank {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Params: Hashable, Sendable, JSON.Coded {
        public var k: Int64?

        public init(k: Int64? = nil) {
            self.k = k
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Rerank {
    public enum Strategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rrf
        case weighted
        case other(String)
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.ConsistencyLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Strong": .strong
            case "Eventually": .eventually
            case "Session": .session
            case "Bounded": .bounded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .strong: "Strong"
        case .eventually: "Eventually"
        case .session: "Session"
        case .bounded: "Bounded"
        case .other(let value): value
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.FunctionScore.Functions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BM25": .bm25
            case "TEXTEMBEDDING": .textembedding
            case "RERANK": .rerank
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bm25: "BM25"
        case .textembedding: "TEXTEMBEDDING"
        case .rerank: "RERANK"
        case .other(let value): value
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.FunctionScore.Functions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bm25
        case textembedding
        case rerank
        case other(String)
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.FunctionScore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Functions: Hashable, Sendable, JSON.Coded {
        @Named("inputFieldNames")
        public var inputFieldNames: [String]
        public var name: String
        @Named("outputFieldNames")
        public var outputFieldNames: [String]
        public var type: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.FunctionScore.Functions.TypeValue
        public var description: String?
        public var params: JSON?

        public init(
            inputFieldNames: [String],
            name: String,
            outputFieldNames: [String],
            type: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.FunctionScore.Functions.TypeValue,
            description: String? = nil,
            params: JSON? = nil
        ) {
            self.inputFieldNames = inputFieldNames
            self.name = name
            self.outputFieldNames = outputFieldNames
            self.type = type
            self.description = description
            self.params = params
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.FunctionChains.Ops.Expr {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Args: Hashable, Sendable, JSON.Coded {
        public var column: String?
        public var literal: JSON?

        public init(column: String? = nil, literal: JSON? = nil) {
            self.column = column
            self.literal = literal
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.FunctionChains.Ops {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Expr: Hashable, Sendable, JSON.Coded {
        public var args: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.FunctionChains.Ops.Expr.Args]?
        public var name: String?
        public var params: JSON?

        public init(args: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.FunctionChains.Ops.Expr.Args]? = nil, name: String? = nil, params: JSON? = nil) {
            self.args = args
            self.name = name
            self.params = params
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.FunctionChains {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ops: Hashable, Sendable, JSON.Coded {
        public var expr: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.FunctionChains.Ops.Expr?
        public var inputs: [String]?
        public var op: String?
        public var outputs: [String]?
        public var params: JSON?

        public init(
            expr: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.FunctionChains.Ops.Expr? = nil,
            inputs: [String]? = nil,
            op: String? = nil,
            outputs: [String]? = nil,
            params: JSON? = nil
        ) {
            self.expr = expr
            self.inputs = inputs
            self.op = op
            self.outputs = outputs
            self.params = params
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Search: Hashable, Sendable, JSON.Coded {
        public var data: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Search.Data]
        public var limit: Int64
        @Named("annsField")
        public var annsField: String?
        public var filter: String?
        @Named("groupingField")
        public var groupingField: String?
        @Named("metricType")
        public var metricType: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Search.MetricType?
        public var offset: Int64?
        public var params: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Search.Params?
        @Named("exprParams")
        public var exprParams: JSON?
        @Named("functionChains")
        public var functionChains: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Search.FunctionChains]?

        public init(
            data: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Search.Data],
            limit: Int64,
            annsField: String? = nil,
            filter: String? = nil,
            groupingField: String? = nil,
            metricType: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Search.MetricType? = nil,
            offset: Int64? = nil,
            params: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Search.Params? = nil,
            exprParams: JSON? = nil,
            functionChains: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Search.FunctionChains]? = nil
        ) {
            self.data = data
            self.limit = limit
            self.annsField = annsField
            self.filter = filter
            self.groupingField = groupingField
            self.metricType = metricType
            self.offset = offset
            self.params = params
            self.exprParams = exprParams
            self.functionChains = functionChains
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rerank: Hashable, Sendable, JSON.Coded {
        public var params: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Rerank.Params?
        public var strategy: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Rerank.Strategy?

        public init(
            params: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Rerank.Params? = nil,
            strategy: ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Rerank.Strategy? = nil
        ) {
            self.params = params
            self.strategy = strategy
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch {
    public enum ConsistencyLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strong
        case eventually
        case session
        case bounded
        case other(String)
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionScore: Hashable, Sendable, JSON.Coded {
        public var functions: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.FunctionScore.Functions]?
        public var params: JSON?

        public init(functions: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.FunctionScore.Functions]? = nil, params: JSON? = nil) {
            self.functions = functions
            self.params = params
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionChains: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var ops: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.FunctionChains.Ops]?
        public var stage: String?

        public init(name: String? = nil, ops: [ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.FunctionChains.Ops]? = nil, stage: String? = nil) {
            self.name = name
            self.ops = ops
            self.stage = stage
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.HybridSearch.Data.Id {
    public static var coder: Zilliz.Milvus.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.HybridSearch.Data {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.HybridSearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.HybridSearch.Data.Id?
        public var distance: Double?
        public var grp: String?
        @Rest
        public var additional: [String: JSON]

        public init(id: ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.HybridSearch.Data.Id? = nil, distance: Double? = nil, grp: String? = nil, additional: [String: JSON] = [:]) {
            self.id = id
            self.distance = distance
            self.grp = grp
            self.additional = additional
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.GetHeaders.Values.AcceptTypeFloatVectorEncoding {
    public var description: String { rawValue }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.GetHeaders.Values {
    public enum AcceptTypeFloatVectorEncoding: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case array
        case base64
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.GetHeaders {
    public static var names: [String] { ["Accept-Type-Float-Vector-Encoding"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(acceptTypeFloatVectorEncoding: values.acceptTypeFloatVectorEncoding)
    }

    public var values: Values { .init(acceptTypeFloatVectorEncoding: acceptTypeFloatVectorEncoding) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Accept-Type-Float-Vector-Encoding")
        public var acceptTypeFloatVectorEncoding: Zilliz.Milvus.Change<ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.GetHeaders.Values.AcceptTypeFloatVectorEncoding>?

        public init(acceptTypeFloatVectorEncoding: Zilliz.Milvus.Change<ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.GetHeaders.Values.AcceptTypeFloatVectorEncoding>? = nil) {
            self.acceptTypeFloatVectorEncoding = acceptTypeFloatVectorEncoding
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Get.Id {
    public static var coder: Zilliz.Milvus.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .textList(try JSON.Array(String.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .integerList(try JSON.Array(Int64.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .textList(let value): try JSON.Array(String.coder).json(value)
                case .integerList(let value): try JSON.Array(Int64.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Get.ConsistencyLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Strong": .strong
            case "Eventually": .eventually
            case "Session": .session
            case "Bounded": .bounded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .strong: "Strong"
        case .eventually: "Eventually"
        case .session: "Session"
        case .bounded: "Bounded"
        case .other(let value): value
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Get {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        indirect case textList([String])
        indirect case integerList([Int64])
        case other(JSON)
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Get {
    public enum ConsistencyLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strong
        case eventually
        case session
        case bounded
        case other(String)
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Get.Data.Id {
    public static var coder: Zilliz.Milvus.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Get.Data {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Get.Data.Id?
        @Rest
        public var additional: [String: JSON]

        public init(id: ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Get.Data.Id? = nil, additional: [String: JSON] = [:]) {
            self.id = id
            self.additional = additional
        }
    }
}
