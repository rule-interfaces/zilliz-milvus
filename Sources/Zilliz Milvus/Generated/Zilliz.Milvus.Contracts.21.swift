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
    public struct FileResources: FileResources.Interface, Sendable {
        public protocol Interface {
            func add(_ request: ZillizMilvusContracts.API.V2.Vectordb.FileResources.Request.Add) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.FileResources.Reply.Add
            func list(_ request: ZillizMilvusContracts.API.V2.Vectordb.FileResources.Request.List) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.FileResources.Reply.List
            func remove(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.FileResources.Request.Remove
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.FileResources.Reply.Remove
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.FileResources: HTTP.Interface {}

extension ZillizMilvusContracts.API.V2.Vectordb.FileResources.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/file_resources/add"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.FileResources.Request.Add.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.FileResources.Reply.Add.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.FileResources.Reply.Add.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.FileResources.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/file_resources/list"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.FileResources.Request.List.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.FileResources.Reply.List.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.FileResources.Reply.List.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.FileResources.Remove: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/file_resources/remove"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.FileResources.Request.Remove.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.FileResources.Reply.Remove.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.FileResources.Reply.Remove.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.FileResources {
    public enum Request {}
}

extension ZillizMilvusContracts.API.V2.Vectordb.FileResources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var path: String

        public init(name: String, path: String) {
            self.name = name
            self.path = path
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.FileResources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {

        public init() {
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.FileResources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Remove: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.FileResources {
    public enum Reply {}
}

extension ZillizMilvusContracts.API.V2.Vectordb.FileResources.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.FileResources.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var data: [ZillizMilvusContracts.API.V2.Vectordb.FileResources.Reply.List.Data]

        public init(code: Int64, data: [ZillizMilvusContracts.API.V2.Vectordb.FileResources.Reply.List.Data]) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.FileResources.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Remove: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.FileResources.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var name: String
        public var path: String

        public init(id: Int64, name: String, path: String) {
            self.id = id
            self.name = name
            self.path = path
        }
    }
}
