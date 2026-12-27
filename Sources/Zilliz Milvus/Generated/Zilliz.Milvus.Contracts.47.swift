public import Zilliz_Milvus_Types

extension Zilliz.Milvus.Path.V2.Vectordb {
    public struct PrivilegeGroups: Sendable {
        package let contract: ZillizMilvusContracts.API
    }
}

extension Zilliz.Milvus.Path.V2.Vectordb {
    public var privilegeGroups: Zilliz.Milvus.Path.V2.Vectordb.PrivilegeGroups { .init(contract: contract) }
}

extension Zilliz.Milvus.Path.V2.Vectordb.PrivilegeGroups {
    public func create(privilegeGroupName: String, privileges: [String]? = nil) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply.Create {
        try await self.contract.v2.vectordb.privilegeGroups.create(ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Request.Create(privilegeGroupName: privilegeGroupName, privileges: privileges))
    }

    public func drop(privilegeGroupName: String, privileges: [String]? = nil) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply.Drop {
        try await self.contract.v2.vectordb.privilegeGroups.drop(ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Request.Drop(privilegeGroupName: privilegeGroupName, privileges: privileges))
    }

    public func list(dbName: String? = nil) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply.List {
        try await self.contract.v2.vectordb.privilegeGroups.list(ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Request.List(dbName: dbName))
    }

    public func addPrivilegesToGroup(
        privilegeGroupName: String,
        privileges: [String]? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply.AddPrivilegesToGroup {
        try await self.contract.v2.vectordb.privilegeGroups.addPrivilegesToGroup(
            ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Request.AddPrivilegesToGroup(privilegeGroupName: privilegeGroupName, privileges: privileges)
        )
    }

    public func removePrivilegesFromGroup(
        privilegeGroupName: String,
        privileges: [String]? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply.RemovePrivilegesFromGroup {
        try await self.contract.v2.vectordb.privilegeGroups.removePrivilegesFromGroup(
            ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Request.RemovePrivilegesFromGroup(privilegeGroupName: privilegeGroupName, privileges: privileges)
        )
    }
}
