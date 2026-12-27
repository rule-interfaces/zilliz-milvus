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
    public struct Roles: Roles.Interface, Sendable {
        public protocol Interface {
            func list(_ request: ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.List) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.List
            func describe(_ request: ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.Describe) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.Describe
            func create(_ request: ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.Create) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.Create
            func grantPrivilege(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.GrantPrivilege
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.GrantPrivilege
            func revokePrivilege(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.RevokePrivilege
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.RevokePrivilege
            func drop(_ request: ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.Drop) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.Drop
            func grantPrivilegeV2(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.GrantPrivilegeV2
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.GrantPrivilegeV2
            func revokePrivilegeV2(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.RevokePrivilegeV2
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.RevokePrivilegeV2
            func alter(_ request: ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.Alter) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.Alter
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Roles: HTTP.Interface {}

extension ZillizMilvusContracts.API.V2.Vectordb.Roles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/roles/list"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.List.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.List.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.List.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Roles.Describe: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/roles/describe"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.Describe.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.Describe.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.Describe.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Roles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/roles/create"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.Create.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.Create.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Roles.GrantPrivilege: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/roles/grant_privilege"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.GrantPrivilege.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.GrantPrivilege.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.GrantPrivilege.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Roles.RevokePrivilege: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/roles/revoke_privilege"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.RevokePrivilege.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.RevokePrivilege.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.RevokePrivilege.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Roles.Drop: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/roles/drop"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.Drop.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.Drop.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.Drop.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Roles.GrantPrivilegeV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/roles/grant_privilege_v2"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.GrantPrivilegeV2.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.GrantPrivilegeV2.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.GrantPrivilegeV2.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Roles.RevokePrivilegeV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/roles/revoke_privilege_v2"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.RevokePrivilegeV2.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.RevokePrivilegeV2.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.RevokePrivilegeV2.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Roles.Alter: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/roles/alter"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.Alter.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.Alter.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.Alter.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Roles {
    public enum Request {}
}

extension ZillizMilvusContracts.API.V2.Vectordb.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("dbName")
        public var dbName: String?

        public init(dbName: String? = nil) {
            self.dbName = dbName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Describe: Hashable, Sendable, JSON.Coded {
        @Named("roleName")
        public var roleName: String
        @Named("dbName")
        public var dbName: String?
        public var description: String?

        public init(roleName: String, dbName: String? = nil, description: String? = nil) {
            self.roleName = roleName
            self.dbName = dbName
            self.description = description
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("roleName")
        public var roleName: String
        public var description: String?
        @Named("dbName")
        public var dbName: String?

        public init(roleName: String, description: String? = nil, dbName: String? = nil) {
            self.roleName = roleName
            self.description = description
            self.dbName = dbName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GrantPrivilege: Hashable, Sendable, JSON.Coded {
        @Named("roleName")
        public var roleName: String
        @Named("objectType")
        public var objectType: String
        @Named("objectName")
        public var objectName: String
        public var privilege: String
        @Named("dbName")
        public var dbName: String?

        public init(roleName: String, objectType: String, objectName: String, privilege: String, dbName: String? = nil) {
            self.roleName = roleName
            self.objectType = objectType
            self.objectName = objectName
            self.privilege = privilege
            self.dbName = dbName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RevokePrivilege: Hashable, Sendable, JSON.Coded {
        @Named("roleName")
        public var roleName: String
        @Named("objectType")
        public var objectType: String
        @Named("objectName")
        public var objectName: String
        public var privilege: String
        @Named("dbName")
        public var dbName: String?

        public init(roleName: String, objectType: String, objectName: String, privilege: String, dbName: String? = nil) {
            self.roleName = roleName
            self.objectType = objectType
            self.objectName = objectName
            self.privilege = privilege
            self.dbName = dbName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Drop: Hashable, Sendable, JSON.Coded {
        @Named("roleName")
        public var roleName: String
        @Named("dbName")
        public var dbName: String?
        public var force: Bool?

        public init(roleName: String, dbName: String? = nil, force: Bool? = nil) {
            self.roleName = roleName
            self.dbName = dbName
            self.force = force
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GrantPrivilegeV2: Hashable, Sendable, JSON.Coded {
        @Named("roleName")
        public var roleName: String
        public var privilege: String
        @Named("dbName")
        public var dbName: String?
        @Named("collectionName")
        public var collectionName: String?

        public init(roleName: String, privilege: String, dbName: String? = nil, collectionName: String? = nil) {
            self.roleName = roleName
            self.privilege = privilege
            self.dbName = dbName
            self.collectionName = collectionName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RevokePrivilegeV2: Hashable, Sendable, JSON.Coded {
        @Named("roleName")
        public var roleName: String
        public var privilege: String
        @Named("dbName")
        public var dbName: String?
        @Named("collectionName")
        public var collectionName: String?

        public init(roleName: String, privilege: String, dbName: String? = nil, collectionName: String? = nil) {
            self.roleName = roleName
            self.privilege = privilege
            self.dbName = dbName
            self.collectionName = collectionName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Alter: Hashable, Sendable, JSON.Coded {
        @Named("roleName")
        public var roleName: String
        public var description: String?
        @Named("dbName")
        public var dbName: String?

        public init(roleName: String, description: String? = nil, dbName: String? = nil) {
            self.roleName = roleName
            self.description = description
            self.dbName = dbName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Roles {
    public enum Reply {}
}

extension ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply {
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

extension ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Describe: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: [ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.Describe.Data]?
        public var description: String?

        public init(code: Int64? = nil, data: [ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.Describe.Data]? = nil, description: String? = nil) {
            self.code = code
            self.data = data
            self.description = description
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply {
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

extension ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GrantPrivilege: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RevokePrivilege: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply {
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

extension ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GrantPrivilegeV2: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RevokePrivilegeV2: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply {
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

extension ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.Describe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var objectType: String?
        public var privilege: String?
        public var objectName: String?
        public var dbName: String?
        public var grantor: String?

        public init(objectType: String? = nil, privilege: String? = nil, objectName: String? = nil, dbName: String? = nil, grantor: String? = nil) {
            self.objectType = objectType
            self.privilege = privilege
            self.objectName = objectName
            self.dbName = dbName
            self.grantor = grantor
        }
    }
}
