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
    public struct PrivilegeGroups: PrivilegeGroups.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Request.Create
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply.Create
            func drop(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Request.Drop
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply.Drop
            func list(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Request.List
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply.List
            func addPrivilegesToGroup(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Request.AddPrivilegesToGroup
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply.AddPrivilegesToGroup
            func removePrivilegesFromGroup(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Request.RemovePrivilegesFromGroup
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply.RemovePrivilegesFromGroup
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups: HTTP.Interface {}

extension ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/privilege_groups/create"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply.Create.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply.Create.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Drop: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/privilege_groups/drop"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Request.Drop.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply.Drop.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply.Drop.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/privilege_groups/list"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Request.List.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply.List.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply.List.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.AddPrivilegesToGroup: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/privilege_groups/add_privileges_to_group"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Request.AddPrivilegesToGroup.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply.AddPrivilegesToGroup.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply.AddPrivilegesToGroup.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.RemovePrivilegesFromGroup: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/privilege_groups/remove_privileges_from_group"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Request.RemovePrivilegesFromGroup.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply.RemovePrivilegesFromGroup.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply.RemovePrivilegesFromGroup.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups {
    public enum Request {}
}

extension ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("privilegeGroupName")
        public var privilegeGroupName: String
        public var privileges: [String]?

        public init(privilegeGroupName: String, privileges: [String]? = nil) {
            self.privilegeGroupName = privilegeGroupName
            self.privileges = privileges
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Drop: Hashable, Sendable, JSON.Coded {
        @Named("privilegeGroupName")
        public var privilegeGroupName: String
        public var privileges: [String]?

        public init(privilegeGroupName: String, privileges: [String]? = nil) {
            self.privilegeGroupName = privilegeGroupName
            self.privileges = privileges
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("dbName")
        public var dbName: String?

        public init(dbName: String? = nil) {
            self.dbName = dbName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddPrivilegesToGroup: Hashable, Sendable, JSON.Coded {
        @Named("privilegeGroupName")
        public var privilegeGroupName: String
        public var privileges: [String]?

        public init(privilegeGroupName: String, privileges: [String]? = nil) {
            self.privilegeGroupName = privilegeGroupName
            self.privileges = privileges
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemovePrivilegesFromGroup: Hashable, Sendable, JSON.Coded {
        @Named("privilegeGroupName")
        public var privilegeGroupName: String
        public var privileges: [String]?

        public init(privilegeGroupName: String, privileges: [String]? = nil) {
            self.privilegeGroupName = privilegeGroupName
            self.privileges = privileges
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups {
    public enum Reply {}
}

extension ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply {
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

extension ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply {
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

extension ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply.List.Data?

        public init(code: Int64? = nil, data: ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply.List.Data? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddPrivilegesToGroup: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemovePrivilegesFromGroup: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply.List.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrivilegeGroups: Hashable, Sendable, JSON.Coded {
        @Named("privilegeGroupName")
        public var privilegeGroupName: String?
        public var privileges: String?

        public init(privilegeGroupName: String? = nil, privileges: String? = nil) {
            self.privilegeGroupName = privilegeGroupName
            self.privileges = privileges
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("privilegeGroups")
        public var privilegeGroups: [ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply.List.Data.PrivilegeGroups]?

        public init(privilegeGroups: [ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply.List.Data.PrivilegeGroups]? = nil) {
            self.privilegeGroups = privilegeGroups
        }
    }
}
