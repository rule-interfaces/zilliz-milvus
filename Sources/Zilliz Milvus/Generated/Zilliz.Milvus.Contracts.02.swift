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

extension ZillizMilvusContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Vector: Vector.Interface, Sendable {
        public protocol Interface {
            var collections: ZillizMilvusContracts.API.V1.Vector.Collections { get }
            func delete(_ request: ZillizMilvusContracts.API.V1.Vector.Request.Delete) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V1.Vector.Reply.Delete
            func insert(_ request: ZillizMilvusContracts.API.V1.Vector.Request.Insert) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V1.Vector.Reply.Insert
            func upsert(_ request: ZillizMilvusContracts.API.V1.Vector.Request.Upsert) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V1.Vector.Reply.Upsert
            func search(_ request: ZillizMilvusContracts.API.V1.Vector.Request.Search) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V1.Vector.Reply.Search
            func query(_ request: ZillizMilvusContracts.API.V1.Vector.Request.Query) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V1.Vector.Reply.Query
            func get(_ request: ZillizMilvusContracts.API.V1.Vector.Request.Get) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V1.Vector.Reply.Get
        }
    }
}

extension ZillizMilvusContracts.API.V1.Vector: HTTP.Interface {}

extension ZillizMilvusContracts.API.V1.Vector.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/vector/delete"
        HTTP.Body.json(ZillizMilvusContracts.API.V1.Vector.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V1.Vector.Reply.Delete.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V1.Vector.Reply.Delete.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Insert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/vector/insert"
        HTTP.Body.json(ZillizMilvusContracts.API.V1.Vector.Request.Insert.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V1.Vector.Reply.Insert.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V1.Vector.Reply.Insert.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/vector/upsert"
        HTTP.Body.json(ZillizMilvusContracts.API.V1.Vector.Request.Upsert.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V1.Vector.Reply.Upsert.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V1.Vector.Reply.Upsert.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Search: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/vector/search"
        HTTP.Body.json(ZillizMilvusContracts.API.V1.Vector.Request.Search.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V1.Vector.Reply.Search.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V1.Vector.Reply.Search.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/vector/query"
        HTTP.Body.json(ZillizMilvusContracts.API.V1.Vector.Request.Query.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V1.Vector.Reply.Query.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V1.Vector.Reply.Query.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/vector/get"
        HTTP.Body.json(ZillizMilvusContracts.API.V1.Vector.Request.Get.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V1.Vector.Reply.Get.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V1.Vector.Reply.Get.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V1.Vector {
    public enum Request {}
}

extension ZillizMilvusContracts.API.V1.Vector.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        public var id: ZillizMilvusContracts.API.V1.Vector.Request.Delete.Id
        @Named("dbName")
        public var dbName: String?

        public init(collectionName: String, id: ZillizMilvusContracts.API.V1.Vector.Request.Delete.Id, dbName: String? = nil) {
            self.collectionName = collectionName
            self.id = id
            self.dbName = dbName
        }
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Insert: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        public var data: ZillizMilvusContracts.API.V1.Vector.Request.Insert.Data
        @Named("dbName")
        public var dbName: String?
        @Named("partitionName")
        public var partitionName: String?

        public init(collectionName: String, data: ZillizMilvusContracts.API.V1.Vector.Request.Insert.Data, dbName: String? = nil, partitionName: String? = nil) {
            self.collectionName = collectionName
            self.data = data
            self.dbName = dbName
            self.partitionName = partitionName
        }
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        public var data: ZillizMilvusContracts.API.V1.Vector.Request.Upsert.Data
        @Named("dbName")
        public var dbName: String?

        public init(collectionName: String, data: ZillizMilvusContracts.API.V1.Vector.Request.Upsert.Data, dbName: String? = nil) {
            self.collectionName = collectionName
            self.data = data
            self.dbName = dbName
        }
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Search: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        public var vector: [Double]
        @Named("dbName")
        public var dbName: String?
        @Named("partitionNames")
        public var partitionNames: [String]?
        public var filter: String?
        public var limit: Int64?
        public var offset: Int64?
        @Named("outputFields")
        public var outputFields: [String]?
        public var params: ZillizMilvusContracts.API.V1.Vector.Request.Search.Params?

        public init(
            collectionName: String,
            vector: [Double],
            dbName: String? = nil,
            partitionNames: [String]? = nil,
            filter: String? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil,
            outputFields: [String]? = nil,
            params: ZillizMilvusContracts.API.V1.Vector.Request.Search.Params? = nil
        ) {
            self.collectionName = collectionName
            self.vector = vector
            self.dbName = dbName
            self.partitionNames = partitionNames
            self.filter = filter
            self.limit = limit
            self.offset = offset
            self.outputFields = outputFields
            self.params = params
        }
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        public var filter: String
        @Named("dbName")
        public var dbName: String?
        @Named("partitionNames")
        public var partitionNames: [String]?
        public var limit: Int64?
        public var offset: Int64?
        @Named("outputFields")
        public var outputFields: [String]?

        public init(collectionName: String, filter: String, dbName: String? = nil, partitionNames: [String]? = nil, limit: Int64? = nil, offset: Int64? = nil, outputFields: [String]? = nil) {
            self.collectionName = collectionName
            self.filter = filter
            self.dbName = dbName
            self.partitionNames = partitionNames
            self.limit = limit
            self.offset = offset
            self.outputFields = outputFields
        }
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        public var id: ZillizMilvusContracts.API.V1.Vector.Request.Get.Id
        @Named("dbName")
        public var dbName: String?
        @Named("partitionNames")
        public var partitionNames: [String]?
        @Named("outputFields")
        public var outputFields: [String]?

        public init(collectionName: String, id: ZillizMilvusContracts.API.V1.Vector.Request.Get.Id, dbName: String? = nil, partitionNames: [String]? = nil, outputFields: [String]? = nil) {
            self.collectionName = collectionName
            self.id = id
            self.dbName = dbName
            self.partitionNames = partitionNames
            self.outputFields = outputFields
        }
    }
}

extension ZillizMilvusContracts.API.V1.Vector {
    public enum Reply {}
}

extension ZillizMilvusContracts.API.V1.Vector.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Insert: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: ZillizMilvusContracts.API.V1.Vector.Reply.Insert.Data?

        public init(code: Int64? = nil, data: ZillizMilvusContracts.API.V1.Vector.Reply.Insert.Data? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: ZillizMilvusContracts.API.V1.Vector.Reply.Upsert.Data?

        public init(code: Int64? = nil, data: ZillizMilvusContracts.API.V1.Vector.Reply.Upsert.Data? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Search: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: [ZillizMilvusContracts.API.V1.Vector.Reply.Search.Data]?

        public init(code: Int64? = nil, data: [ZillizMilvusContracts.API.V1.Vector.Reply.Search.Data]? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: [JSON]?

        public init(code: Int64? = nil, data: [JSON]? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: [JSON]?

        public init(code: Int64? = nil, data: [JSON]? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Request.Delete.Id {
    public static var coder: Zilliz.Milvus.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .textList(try JSON.Array(String.coder).parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isArray { return .integerList(try JSON.Array(Int64.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .textList(let value): try JSON.Array(String.coder).json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .integerList(let value): try JSON.Array(Int64.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Request.Delete {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case textList([String])
        indirect case integer(Int64)
        indirect case integerList([Int64])
        case other(JSON)
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Request.Insert.Data {
    public static var coder: Zilliz.Milvus.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .list(let value): try JSON.Array(JSON.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Request.Insert {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case list([JSON])
        case other(JSON)
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Reply.Insert {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("insertCount")
        public var insertCount: Int64?
        @Named("insertIds")
        public var insertIds: [String]?

        public init(insertCount: Int64? = nil, insertIds: [String]? = nil) {
            self.insertCount = insertCount
            self.insertIds = insertIds
        }
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Request.Upsert.Data {
    public static var coder: Zilliz.Milvus.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .list(let value): try JSON.Array(JSON.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Request.Upsert {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case list([JSON])
        case other(JSON)
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Reply.Upsert {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("upsertCount")
        public var upsertCount: Int64?
        @Named("upsertIds")
        public var upsertIds: [String]?

        public init(upsertCount: Int64? = nil, upsertIds: [String]? = nil) {
            self.upsertCount = upsertCount
            self.upsertIds = upsertIds
        }
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Request.Search {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Params: Hashable, Sendable, JSON.Coded {
        public var rangeFilter: Double
        public var radius: Double?

        public init(rangeFilter: Double, radius: Double? = nil) {
            self.rangeFilter = rangeFilter
            self.radius = radius
        }
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Reply.Search {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var distance: Double?

        public init(id: Int64? = nil, distance: Double? = nil) {
            self.id = id
            self.distance = distance
        }
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Request.Get.Id {
    public static var coder: Zilliz.Milvus.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .textList(try JSON.Array(String.coder).parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isArray { return .integerList(try JSON.Array(Int64.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .textList(let value): try JSON.Array(String.coder).json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .integerList(let value): try JSON.Array(Int64.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ZillizMilvusContracts.API.V1.Vector.Request.Get {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case textList([String])
        indirect case integer(Int64)
        indirect case integerList([Int64])
        case other(JSON)
    }
}
