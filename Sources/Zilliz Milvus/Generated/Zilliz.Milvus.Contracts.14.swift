import Coder_Macros
public import HTTP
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
    public struct Indexes: Indexes.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.Create) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.Create
            func describe(_ request: ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.Describe) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.Describe
            func alterProperties(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.AlterProperties
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.AlterProperties
            func dropProperties(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.DropProperties
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.DropProperties
            func drop(_ request: ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.Drop) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.Drop
            func list(_ request: ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.List) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.List
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Indexes: HTTP.Interface {}

extension ZillizMilvusContracts.API.V2.Vectordb.Indexes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/indexes/create"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.Create.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.Create.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Indexes.Describe: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/indexes/describe"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.Describe.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.Describe.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.Describe.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Indexes.AlterProperties: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/indexes/alter_properties"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.AlterProperties.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.AlterProperties.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.AlterProperties.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Indexes.DropProperties: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/indexes/drop_properties"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.DropProperties.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.DropProperties.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.DropProperties.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Indexes.Drop: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/indexes/drop"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.Drop.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.Drop.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.Drop.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Indexes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/indexes/list"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.List.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.List.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.List.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Indexes {
    public enum Request {}
}

extension ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("indexParams")
        public var indexParams: [ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.Create.IndexParams]
        @Named("dbName")
        public var dbName: String?

        public init(collectionName: String, indexParams: [ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.Create.IndexParams], dbName: String? = nil) {
            self.collectionName = collectionName
            self.indexParams = indexParams
            self.dbName = dbName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Describe: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("indexName")
        public var indexName: String
        @Named("dbName")
        public var dbName: String?
        public var timestamp: Int64?

        public init(collectionName: String, indexName: String, dbName: String? = nil, timestamp: Int64? = nil) {
            self.collectionName = collectionName
            self.indexName = indexName
            self.dbName = dbName
            self.timestamp = timestamp
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlterProperties: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("indexName")
        public var indexName: String
        @Named("dbName")
        public var dbName: String?
        public var properties: ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.AlterProperties.Properties?

        public init(collectionName: String, indexName: String, dbName: String? = nil, properties: ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.AlterProperties.Properties? = nil) {
            self.collectionName = collectionName
            self.indexName = indexName
            self.dbName = dbName
            self.properties = properties
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DropProperties: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("indexName")
        public var indexName: String
        @Named("dbName")
        public var dbName: String?
        @Named("propertyKeys")
        public var propertyKeys: [ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.DropProperties.PropertyKeys]?

        public init(collectionName: String, indexName: String, dbName: String? = nil, propertyKeys: [ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.DropProperties.PropertyKeys]? = nil) {
            self.collectionName = collectionName
            self.indexName = indexName
            self.dbName = dbName
            self.propertyKeys = propertyKeys
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Drop: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("indexName")
        public var indexName: String
        @Named("dbName")
        public var dbName: String?
        public var timestamp: Int64?

        public init(collectionName: String, indexName: String, dbName: String? = nil, timestamp: Int64? = nil) {
            self.collectionName = collectionName
            self.indexName = indexName
            self.dbName = dbName
            self.timestamp = timestamp
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("dbName")
        public var dbName: String?
        @Named("partitionNames")
        public var partitionNames: [String]?

        public init(collectionName: String, dbName: String? = nil, partitionNames: [String]? = nil) {
            self.collectionName = collectionName
            self.dbName = dbName
            self.partitionNames = partitionNames
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Indexes {
    public enum Reply {}
}

extension ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Describe: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: [ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.Describe.Data]?

        public init(code: Int64? = nil, data: [ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.Describe.Data]? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlterProperties: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DropProperties: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Drop: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: [String]?

        public init(code: Int64? = nil, data: [String]? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.Create.IndexParams.MetricType {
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

extension ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.Create.IndexParams {
    public enum MetricType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case l2
        case ip
        case cosine
        case other(String)
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.Create.IndexParams {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Params: Hashable, Sendable, JSON.Coded {
        @Named("M")
        public var m: Int64?
        @Named("efConstruction")
        public var efConstruction: Int64?
        public var nlist: Int64?

        public init(m: Int64? = nil, efConstruction: Int64? = nil, nlist: Int64? = nil) {
            self.m = m
            self.efConstruction = efConstruction
            self.nlist = nlist
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndexParams: Hashable, Sendable, JSON.Coded {
        @Named("fieldName")
        public var fieldName: String
        @Named("metricType")
        public var metricType: ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.Create.IndexParams.MetricType?
        @Named("indexName")
        public var indexName: String?
        @Named("indexType")
        public var indexType: String?
        public var params: ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.Create.IndexParams.Params?

        public init(
            fieldName: String,
            metricType: ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.Create.IndexParams.MetricType? = nil,
            indexName: String? = nil,
            indexType: String? = nil,
            params: ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.Create.IndexParams.Params? = nil
        ) {
            self.fieldName = fieldName
            self.metricType = metricType
            self.indexName = indexName
            self.indexType = indexType
            self.params = params
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.Describe.Data.Warmup {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sync": .sync
            case "async": .async
            case "disable": .disable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sync: "sync"
        case .async: "async"
        case .disable: "disable"
        case .other(let value): value
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.Describe.Data {
    public enum Warmup: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sync
        case async
        case disable
        case other(String)
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.Describe.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndexParams: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var value: String?

        public init(key: String? = nil, value: String? = nil) {
            self.key = key
            self.value = value
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.Describe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("indexName")
        public var indexName: String?
        @Named("fieldName")
        public var fieldName: String?
        @Named("indexType")
        public var indexType: String?
        @Named("metricType")
        public var metricType: String?
        @Named("mmap.enabled")
        public var mmapEnabled: String?
        @Named("indexoffsetcache.enabled")
        public var indexoffsetcacheEnabled: String?
        public var warmup: ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.Describe.Data.Warmup?
        @Named("totalRows")
        public var totalRows: Int64?
        @Named("pendingRows")
        public var pendingRows: Int64?
        @Named("indexedRows")
        public var indexedRows: Int64?
        @Named("indexState")
        public var indexState: String?
        @Named("failReason")
        public var failReason: String?
        @Named("minIndexVersion")
        public var minIndexVersion: Int32?
        @Named("maxIndexVersion")
        public var maxIndexVersion: Int32?
        @Named("indexParams")
        public var indexParams: [ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.Describe.Data.IndexParams]?

        public init(
            indexName: String? = nil,
            fieldName: String? = nil,
            indexType: String? = nil,
            metricType: String? = nil,
            mmapEnabled: String? = nil,
            indexoffsetcacheEnabled: String? = nil,
            warmup: ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.Describe.Data.Warmup? = nil,
            totalRows: Int64? = nil,
            pendingRows: Int64? = nil,
            indexedRows: Int64? = nil,
            indexState: String? = nil,
            failReason: String? = nil,
            minIndexVersion: Int32? = nil,
            maxIndexVersion: Int32? = nil,
            indexParams: [ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.Describe.Data.IndexParams]? = nil
        ) {
            self.indexName = indexName
            self.fieldName = fieldName
            self.indexType = indexType
            self.metricType = metricType
            self.mmapEnabled = mmapEnabled
            self.indexoffsetcacheEnabled = indexoffsetcacheEnabled
            self.warmup = warmup
            self.totalRows = totalRows
            self.pendingRows = pendingRows
            self.indexedRows = indexedRows
            self.indexState = indexState
            self.failReason = failReason
            self.minIndexVersion = minIndexVersion
            self.maxIndexVersion = maxIndexVersion
            self.indexParams = indexParams
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.AlterProperties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        @Named("mmap.enabled")
        public var mmapEnabled: Bool?
        @Named("indexoffsetcache.enabled")
        public var indexoffsetcacheEnabled: Bool?
        public var warmup: Bool?

        public init(mmapEnabled: Bool? = nil, indexoffsetcacheEnabled: Bool? = nil, warmup: Bool? = nil) {
            self.mmapEnabled = mmapEnabled
            self.indexoffsetcacheEnabled = indexoffsetcacheEnabled
            self.warmup = warmup
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.DropProperties.PropertyKeys {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mmap.enabled": .mmapEnabled
            case "indexoffsetcache.enabled": .indexoffsetcacheEnabled
            case "warmup": .warmup
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mmapEnabled: "mmap.enabled"
        case .indexoffsetcacheEnabled: "indexoffsetcache.enabled"
        case .warmup: "warmup"
        case .other(let value): value
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.DropProperties {
    public enum PropertyKeys: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mmapEnabled
        case indexoffsetcacheEnabled
        case warmup
        case other(String)
    }
}
