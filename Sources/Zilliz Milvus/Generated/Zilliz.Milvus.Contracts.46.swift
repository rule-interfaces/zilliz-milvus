public import Zilliz_Milvus_Types

extension Zilliz.Milvus.Path.V2.Vectordb {
    public struct Users: Sendable {
        package let contract: ZillizMilvusContracts.API
    }
}

extension Zilliz.Milvus.Path.V2.Vectordb {
    public var users: Zilliz.Milvus.Path.V2.Vectordb.Users { .init(contract: contract) }
}

extension Zilliz.Milvus.Path.V2.Vectordb.Users {
    public func create(userName: String, password: String, description: String? = nil) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.Create {
        try await self.contract.v2.vectordb.users.create(ZillizMilvusContracts.API.V2.Vectordb.Users.Request.Create(userName: userName, password: password, description: description))
    }

    public func describe(userName: String) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.Describe {
        try await self.contract.v2.vectordb.users.describe(ZillizMilvusContracts.API.V2.Vectordb.Users.Request.Describe(userName: userName))
    }

    public func list(dbName: String? = nil) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.List {
        try await self.contract.v2.vectordb.users.list(ZillizMilvusContracts.API.V2.Vectordb.Users.Request.List(dbName: dbName))
    }

    public func drop(userName: String) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.Drop {
        try await self.contract.v2.vectordb.users.drop(ZillizMilvusContracts.API.V2.Vectordb.Users.Request.Drop(userName: userName))
    }

    public func updatePassword(
        userName: String,
        password: String? = nil,
        newPassword: String? = nil,
        description: String? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.UpdatePassword {
        try await self.contract.v2.vectordb.users.updatePassword(
            ZillizMilvusContracts.API.V2.Vectordb.Users.Request.UpdatePassword(userName: userName, password: password, newPassword: newPassword, description: description)
        )
    }

    public func grantRole(userName: String, roleName: String) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.GrantRole {
        try await self.contract.v2.vectordb.users.grantRole(ZillizMilvusContracts.API.V2.Vectordb.Users.Request.GrantRole(userName: userName, roleName: roleName))
    }

    public func revokeRole(userName: String, roleName: String) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.RevokeRole {
        try await self.contract.v2.vectordb.users.revokeRole(ZillizMilvusContracts.API.V2.Vectordb.Users.Request.RevokeRole(userName: userName, roleName: roleName))
    }
}
