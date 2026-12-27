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
    public struct Aliases: Aliases.Interface, Sendable {
        public protocol Interface {
            func list(_ request: ZillizMilvusContracts.API.V2.Vectordb.Aliases.Request.List) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply.List
            func describe(_ request: ZillizMilvusContracts.API.V2.Vectordb.Aliases.Request.Describe) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply.Describe
            func alter(_ request: ZillizMilvusContracts.API.V2.Vectordb.Aliases.Request.Alter) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply.Alter
            func drop(_ request: ZillizMilvusContracts.API.V2.Vectordb.Aliases.Request.Drop) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply.Drop
            func create(_ request: ZillizMilvusContracts.API.V2.Vectordb.Aliases.Request.Create) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply.Create
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Aliases: HTTP.Interface {}

extension ZillizMilvusContracts.API.V2.Vectordb.Aliases.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/aliases/list"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Aliases.Request.List.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply.List.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply.List.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Aliases.Describe: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/aliases/describe"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Aliases.Request.Describe.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply.Describe.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply.Describe.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Aliases.Alter: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/aliases/alter"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Aliases.Request.Alter.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply.Alter.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply.Alter.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Aliases.Drop: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/aliases/drop"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Aliases.Request.Drop.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply.Drop.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply.Drop.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Aliases.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/aliases/create"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Aliases.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply.Create.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply.Create.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Aliases {
    public enum Request {}
}

extension ZillizMilvusContracts.API.V2.Vectordb.Aliases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("dbName")
        public var dbName: String?
        @Named("collectionName")
        public var collectionName: String?

        public init(dbName: String? = nil, collectionName: String? = nil) {
            self.dbName = dbName
            self.collectionName = collectionName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Aliases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Describe: Hashable, Sendable, JSON.Coded {
        @Named("aliasName")
        public var aliasName: String
        @Named("dbName")
        public var dbName: String?

        public init(aliasName: String, dbName: String? = nil) {
            self.aliasName = aliasName
            self.dbName = dbName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Aliases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Alter: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("aliasName")
        public var aliasName: String
        @Named("dbName")
        public var dbName: String?

        public init(collectionName: String, aliasName: String, dbName: String? = nil) {
            self.collectionName = collectionName
            self.aliasName = aliasName
            self.dbName = dbName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Aliases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Drop: Hashable, Sendable, JSON.Coded {
        @Named("aliasName")
        public var aliasName: String
        @Named("dbName")
        public var dbName: String?

        public init(aliasName: String, dbName: String? = nil) {
            self.aliasName = aliasName
            self.dbName = dbName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Aliases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("aliasName")
        public var aliasName: String
        @Named("dbName")
        public var dbName: String?

        public init(collectionName: String, aliasName: String, dbName: String? = nil) {
            self.collectionName = collectionName
            self.aliasName = aliasName
            self.dbName = dbName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Aliases {
    public enum Reply {}
}

extension ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply {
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

extension ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Describe: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply.Describe.Data?

        public init(code: Int64? = nil, data: ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply.Describe.Data? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Alter: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply {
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

extension ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply {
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

extension ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply.Describe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("dbName")
        public var dbName: String?
        @Named("collectionName")
        public var collectionName: String?
        @Named("aliasName")
        public var aliasName: String?

        public init(dbName: String? = nil, collectionName: String? = nil, aliasName: String? = nil) {
            self.dbName = dbName
            self.collectionName = collectionName
            self.aliasName = aliasName
        }
    }
}
