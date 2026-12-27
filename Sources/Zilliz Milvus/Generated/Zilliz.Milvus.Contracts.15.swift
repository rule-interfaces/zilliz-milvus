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
    public struct Partitions: Partitions.Interface, Sendable {
        public protocol Interface {
            func list(_ request: ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request.List) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.List
            func create(_ request: ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request.Create) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.Create
            func load(_ request: ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request.Load) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.Load
            func release(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request.Release
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.Release
            func has(_ request: ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request.Has) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.Has
            func getStats(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request.GetStats
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.GetStats
            func drop(_ request: ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request.Drop) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.Drop
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Partitions: HTTP.Interface {}

extension ZillizMilvusContracts.API.V2.Vectordb.Partitions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/partitions/list"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request.List.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.List.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.List.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Partitions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/partitions/create"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.Create.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.Create.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Partitions.Load: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/partitions/load"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request.Load.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.Load.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.Load.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Partitions.Release: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/partitions/release"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request.Release.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.Release.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.Release.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Partitions.Has: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/partitions/has"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request.Has.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.Has.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.Has.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Partitions.GetStats: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/partitions/get_stats"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request.GetStats.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.GetStats.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.GetStats.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Partitions.Drop: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/partitions/drop"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request.Drop.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.Drop.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.Drop.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Partitions {
    public enum Request {}
}

extension ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request {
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

extension ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("partitionName")
        public var partitionName: String
        @Named("dbName")
        public var dbName: String?

        public init(collectionName: String, partitionName: String, dbName: String? = nil) {
            self.collectionName = collectionName
            self.partitionName = partitionName
            self.dbName = dbName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Load: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("partitionNames")
        public var partitionNames: [String]
        @Named("dbName")
        public var dbName: String?

        public init(collectionName: String, partitionNames: [String], dbName: String? = nil) {
            self.collectionName = collectionName
            self.partitionNames = partitionNames
            self.dbName = dbName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Release: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("partitionNames")
        public var partitionNames: [String]
        @Named("dbName")
        public var dbName: String?

        public init(collectionName: String, partitionNames: [String], dbName: String? = nil) {
            self.collectionName = collectionName
            self.partitionNames = partitionNames
            self.dbName = dbName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Has: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("partitionName")
        public var partitionName: String
        @Named("dbName")
        public var dbName: String?

        public init(collectionName: String, partitionName: String, dbName: String? = nil) {
            self.collectionName = collectionName
            self.partitionName = partitionName
            self.dbName = dbName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetStats: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("partitionName")
        public var partitionName: String
        @Named("dbName")
        public var dbName: String?

        public init(collectionName: String, partitionName: String, dbName: String? = nil) {
            self.collectionName = collectionName
            self.partitionName = partitionName
            self.dbName = dbName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Drop: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("partitionName")
        public var partitionName: String
        @Named("dbName")
        public var dbName: String?

        public init(collectionName: String, partitionName: String, dbName: String? = nil) {
            self.collectionName = collectionName
            self.partitionName = partitionName
            self.dbName = dbName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Partitions {
    public enum Reply {}
}

extension ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply {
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

extension ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply {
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

extension ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Load: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Release: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Has: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.Has.Data?

        public init(code: Int64? = nil, data: ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.Has.Data? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetStats: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.GetStats.Data?

        public init(code: Int64? = nil, data: ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.GetStats.Data? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply {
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

extension ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.Has {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var has: Bool?

        public init(has: Bool? = nil) {
            self.has = has
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.GetStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("rowCount")
        public var rowCount: Int64?

        public init(rowCount: Int64? = nil) {
            self.rowCount = rowCount
        }
    }
}
