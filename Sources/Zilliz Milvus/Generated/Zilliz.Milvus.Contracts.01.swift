import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Zilliz_Milvus_Types

extension ZillizMilvusContracts.API.V1.Vector {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Collections: Collections.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ZillizMilvusContracts.API.V1.Vector.Collections.Request.ListQuery) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V1.Vector.Collections.Reply.List
            func create(_ request: ZillizMilvusContracts.API.V1.Vector.Collections.Request.Create) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V1.Vector.Collections.Reply.Create
            func describe(
                _ query: ZillizMilvusContracts.API.V1.Vector.Collections.Request.DescribeQuery
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V1.Vector.Collections.Reply.Describe
            func drop(_ request: ZillizMilvusContracts.API.V1.Vector.Collections.Request.Drop) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V1.Vector.Collections.Reply.Drop
        }
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Collections: HTTP.Interface {}

extension ZillizMilvusContracts.API.V1.Vector.Collections.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vector/collections"
        HTTP.Query.form(ZillizMilvusContracts.API.V1.Vector.Collections.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V1.Vector.Collections.Reply.List.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V1.Vector.Collections.Reply.List.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Collections.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/vector/collections/create"
        HTTP.Body.json(ZillizMilvusContracts.API.V1.Vector.Collections.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V1.Vector.Collections.Reply.Create.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V1.Vector.Collections.Reply.Create.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Collections.Describe: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vector/collections/describe"
        HTTP.Query.form(ZillizMilvusContracts.API.V1.Vector.Collections.Request.DescribeQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V1.Vector.Collections.Reply.Describe.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V1.Vector.Collections.Reply.Describe.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Collections.Drop: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/vector/collections/drop"
        HTTP.Body.json(ZillizMilvusContracts.API.V1.Vector.Collections.Request.Drop.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V1.Vector.Collections.Reply.Drop.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V1.Vector.Collections.Reply.Drop.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Collections {
    public enum Request {}
}

extension ZillizMilvusContracts.API.V1.Vector.Collections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("dbName")
        public var dbName: String?

        public init(dbName: String? = nil) {
            self.dbName = dbName
        }
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        public var dimension: Int64
        @Named("dbName")
        public var dbName: String?
        @Named("metricType")
        public var metricType: ZillizMilvusContracts.API.V1.Vector.Collections.Request.Create.MetricType?
        @Named("primaryField")
        public var primaryField: String?
        @Named("vectorField")
        public var vectorField: String?
        public var description: String?

        public init(
            collectionName: String,
            dimension: Int64,
            dbName: String? = nil,
            metricType: ZillizMilvusContracts.API.V1.Vector.Collections.Request.Create.MetricType? = nil,
            primaryField: String? = nil,
            vectorField: String? = nil,
            description: String? = nil
        ) {
            self.collectionName = collectionName
            self.dimension = dimension
            self.dbName = dbName
            self.metricType = metricType
            self.primaryField = primaryField
            self.vectorField = vectorField
            self.description = description
        }
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Collections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DescribeQuery: Hashable, Sendable, Form.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("dbName")
        public var dbName: String?

        public init(collectionName: String, dbName: String? = nil) {
            self.collectionName = collectionName
            self.dbName = dbName
        }
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Drop: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("dbName")
        public var dbName: String?

        public init(collectionName: String, dbName: String? = nil) {
            self.collectionName = collectionName
            self.dbName = dbName
        }
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Collections {
    public enum Reply {}
}

extension ZillizMilvusContracts.API.V1.Vector.Collections.Reply {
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

extension ZillizMilvusContracts.API.V1.Vector.Collections.Reply {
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

extension ZillizMilvusContracts.API.V1.Vector.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Describe: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: ZillizMilvusContracts.API.V1.Vector.Collections.Reply.Describe.Data?

        public init(code: Int64? = nil, data: ZillizMilvusContracts.API.V1.Vector.Collections.Reply.Describe.Data? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Collections.Reply {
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

extension ZillizMilvusContracts.API.V1.Vector.Collections.Request.Create.MetricType {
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

extension ZillizMilvusContracts.API.V1.Vector.Collections.Request.Create {
    public enum MetricType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case l2
        case ip
        case cosine
        case other(String)
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Collections.Reply.Describe.Data.Load {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unload": .unload
            case "loading": .loading
            case "loaded": .loaded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unload: "unload"
        case .loading: "loading"
        case .loaded: "loaded"
        case .other(let value): value
        }
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Collections.Reply.Describe.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fields: Hashable, Sendable, JSON.Coded {
        @Named("autoId")
        public var autoId: Bool?
        public var description: String?
        public var name: String?
        @Named("primaryKey")
        public var primaryKey: Bool?
        public var type: String?

        public init(autoId: Bool? = nil, description: String? = nil, name: String? = nil, primaryKey: Bool? = nil, type: String? = nil) {
            self.autoId = autoId
            self.description = description
            self.name = name
            self.primaryKey = primaryKey
            self.type = type
        }
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Collections.Reply.Describe.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Indexes: Hashable, Sendable, JSON.Coded {
        @Named("fieldName")
        public var fieldName: String?
        @Named("indexName")
        public var indexName: String?
        @Named("metricType")
        public var metricType: String?

        public init(fieldName: String? = nil, indexName: String? = nil, metricType: String? = nil) {
            self.fieldName = fieldName
            self.indexName = indexName
            self.metricType = metricType
        }
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Collections.Reply.Describe.Data {
    public enum Load: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unload
        case loading
        case loaded
        case other(String)
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Collections.Reply.Describe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String?
        public var description: String?
        public var fields: [ZillizMilvusContracts.API.V1.Vector.Collections.Reply.Describe.Data.Fields]?
        public var indexes: [ZillizMilvusContracts.API.V1.Vector.Collections.Reply.Describe.Data.Indexes]?
        public var load: ZillizMilvusContracts.API.V1.Vector.Collections.Reply.Describe.Data.Load?
        @Named("shardsNum")
        public var shardsNum: Int64?
        @Named("enableDynamicField")
        public var enableDynamicField: Bool?

        public init(
            collectionName: String? = nil,
            description: String? = nil,
            fields: [ZillizMilvusContracts.API.V1.Vector.Collections.Reply.Describe.Data.Fields]? = nil,
            indexes: [ZillizMilvusContracts.API.V1.Vector.Collections.Reply.Describe.Data.Indexes]? = nil,
            load: ZillizMilvusContracts.API.V1.Vector.Collections.Reply.Describe.Data.Load? = nil,
            shardsNum: Int64? = nil,
            enableDynamicField: Bool? = nil
        ) {
            self.collectionName = collectionName
            self.description = description
            self.fields = fields
            self.indexes = indexes
            self.load = load
            self.shardsNum = shardsNum
            self.enableDynamicField = enableDynamicField
        }
    }
}
