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
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ZillizMilvusContracts.API.V2.Vectordb.Users.Request.Create) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.Create
            func describe(_ request: ZillizMilvusContracts.API.V2.Vectordb.Users.Request.Describe) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.Describe
            func list(_ request: ZillizMilvusContracts.API.V2.Vectordb.Users.Request.List) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.List
            func drop(_ request: ZillizMilvusContracts.API.V2.Vectordb.Users.Request.Drop) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.Drop
            func updatePassword(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Users.Request.UpdatePassword
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.UpdatePassword
            func grantRole(_ request: ZillizMilvusContracts.API.V2.Vectordb.Users.Request.GrantRole) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.GrantRole
            func revokeRole(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Users.Request.RevokeRole
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.RevokeRole
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Users: HTTP.Interface {}

extension ZillizMilvusContracts.API.V2.Vectordb.Users.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/users/create"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Users.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.Create.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.Create.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Users.Describe: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/users/describe"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Users.Request.Describe.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.Describe.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.Describe.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/users/list"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Users.Request.List.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.List.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.List.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Users.Drop: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/users/drop"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Users.Request.Drop.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.Drop.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.Drop.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Users.UpdatePassword: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/users/update_password"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Users.Request.UpdatePassword.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.UpdatePassword.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.UpdatePassword.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Users.GrantRole: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/users/grant_role"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Users.Request.GrantRole.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.GrantRole.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.GrantRole.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Users.RevokeRole: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/users/revoke_role"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Users.Request.RevokeRole.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.RevokeRole.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.RevokeRole.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Users {
    public enum Request {}
}

extension ZillizMilvusContracts.API.V2.Vectordb.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("userName")
        public var userName: String
        public var password: String
        public var description: String?

        public init(userName: String, password: String, description: String? = nil) {
            self.userName = userName
            self.password = password
            self.description = description
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Describe: Hashable, Sendable, JSON.Coded {
        @Named("userName")
        public var userName: String

        public init(userName: String) {
            self.userName = userName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("dbName")
        public var dbName: String?

        public init(dbName: String? = nil) {
            self.dbName = dbName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Drop: Hashable, Sendable, JSON.Coded {
        @Named("userName")
        public var userName: String

        public init(userName: String) {
            self.userName = userName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdatePassword: Hashable, Sendable, JSON.Coded {
        @Named("userName")
        public var userName: String
        public var password: String?
        @Named("newPassword")
        public var newPassword: String?
        public var description: String?

        public init(userName: String, password: String? = nil, newPassword: String? = nil, description: String? = nil) {
            self.userName = userName
            self.password = password
            self.newPassword = newPassword
            self.description = description
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GrantRole: Hashable, Sendable, JSON.Coded {
        @Named("userName")
        public var userName: String
        @Named("roleName")
        public var roleName: String

        public init(userName: String, roleName: String) {
            self.userName = userName
            self.roleName = roleName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RevokeRole: Hashable, Sendable, JSON.Coded {
        @Named("userName")
        public var userName: String
        @Named("roleName")
        public var roleName: String

        public init(userName: String, roleName: String) {
            self.userName = userName
            self.roleName = roleName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Users {
    public enum Reply {}
}

extension ZillizMilvusContracts.API.V2.Vectordb.Users.Reply {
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

extension ZillizMilvusContracts.API.V2.Vectordb.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Describe: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: [String]?
        public var description: String?

        public init(code: Int64? = nil, data: [String]? = nil, description: String? = nil) {
            self.code = code
            self.data = data
            self.description = description
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Users.Reply {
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

extension ZillizMilvusContracts.API.V2.Vectordb.Users.Reply {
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

extension ZillizMilvusContracts.API.V2.Vectordb.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdatePassword: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GrantRole: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RevokeRole: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}
