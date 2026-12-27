public import Zilliz_Milvus_Types

extension Zilliz.Milvus.Path.V2.Vectordb {
    public struct Roles: Sendable {
        package let contract: ZillizMilvusContracts.API
    }
}

extension Zilliz.Milvus.Path.V2.Vectordb {
    public var roles: Zilliz.Milvus.Path.V2.Vectordb.Roles { .init(contract: contract) }
}

extension Zilliz.Milvus.Path.V2.Vectordb.Roles {
    public func list(dbName: String? = nil) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.List {
        try await self.contract.v2.vectordb.roles.list(ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.List(dbName: dbName))
    }

    public func describe(roleName: String, dbName: String? = nil, description: String? = nil) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.Describe {
        try await self.contract.v2.vectordb.roles.describe(ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.Describe(roleName: roleName, dbName: dbName, description: description))
    }

    public func create(roleName: String, description: String? = nil, dbName: String? = nil) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.Create {
        try await self.contract.v2.vectordb.roles.create(ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.Create(roleName: roleName, description: description, dbName: dbName))
    }

    public func grantPrivilege(
        roleName: String,
        objectType: String,
        objectName: String,
        privilege: String,
        dbName: String? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.GrantPrivilege {
        try await self.contract.v2.vectordb.roles.grantPrivilege(
            ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.GrantPrivilege(roleName: roleName, objectType: objectType, objectName: objectName, privilege: privilege, dbName: dbName)
        )
    }

    public func revokePrivilege(
        roleName: String,
        objectType: String,
        objectName: String,
        privilege: String,
        dbName: String? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.RevokePrivilege {
        try await self.contract.v2.vectordb.roles.revokePrivilege(
            ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.RevokePrivilege(roleName: roleName, objectType: objectType, objectName: objectName, privilege: privilege, dbName: dbName)
        )
    }

    public func drop(roleName: String, dbName: String? = nil, force: Bool? = nil) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.Drop {
        try await self.contract.v2.vectordb.roles.drop(ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.Drop(roleName: roleName, dbName: dbName, force: force))
    }

    public func grantPrivilegeV2(
        roleName: String,
        privilege: String,
        dbName: String? = nil,
        collectionName: String? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.GrantPrivilegeV2 {
        try await self.contract.v2.vectordb.roles.grantPrivilegeV2(
            ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.GrantPrivilegeV2(roleName: roleName, privilege: privilege, dbName: dbName, collectionName: collectionName)
        )
    }

    public func revokePrivilegeV2(
        roleName: String,
        privilege: String,
        dbName: String? = nil,
        collectionName: String? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.RevokePrivilegeV2 {
        try await self.contract.v2.vectordb.roles.revokePrivilegeV2(
            ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.RevokePrivilegeV2(roleName: roleName, privilege: privilege, dbName: dbName, collectionName: collectionName)
        )
    }

    public func alter(roleName: String, description: String? = nil, dbName: String? = nil) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.Alter {
        try await self.contract.v2.vectordb.roles.alter(ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.Alter(roleName: roleName, description: description, dbName: dbName))
    }
}
