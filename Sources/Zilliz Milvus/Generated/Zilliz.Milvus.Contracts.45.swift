public import Zilliz_Milvus_Types

extension Zilliz.Milvus.Path.V2.Vectordb {
    public struct Aliases: Sendable {
        package let contract: ZillizMilvusContracts.API
    }
}

extension Zilliz.Milvus.Path.V2.Vectordb {
    public var aliases: Zilliz.Milvus.Path.V2.Vectordb.Aliases { .init(contract: contract) }
}

extension Zilliz.Milvus.Path.V2.Vectordb.Aliases {
    public func list(dbName: String? = nil, collectionName: String? = nil) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply.List {
        try await self.contract.v2.vectordb.aliases.list(ZillizMilvusContracts.API.V2.Vectordb.Aliases.Request.List(dbName: dbName, collectionName: collectionName))
    }

    public func describe(aliasName: String, dbName: String? = nil) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply.Describe {
        try await self.contract.v2.vectordb.aliases.describe(ZillizMilvusContracts.API.V2.Vectordb.Aliases.Request.Describe(aliasName: aliasName, dbName: dbName))
    }

    public func alter(collectionName: String, aliasName: String, dbName: String? = nil) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply.Alter {
        try await self.contract.v2.vectordb.aliases.alter(ZillizMilvusContracts.API.V2.Vectordb.Aliases.Request.Alter(collectionName: collectionName, aliasName: aliasName, dbName: dbName))
    }

    public func drop(aliasName: String, dbName: String? = nil) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply.Drop {
        try await self.contract.v2.vectordb.aliases.drop(ZillizMilvusContracts.API.V2.Vectordb.Aliases.Request.Drop(aliasName: aliasName, dbName: dbName))
    }

    public func create(collectionName: String, aliasName: String, dbName: String? = nil) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply.Create {
        try await self.contract.v2.vectordb.aliases.create(ZillizMilvusContracts.API.V2.Vectordb.Aliases.Request.Create(collectionName: collectionName, aliasName: aliasName, dbName: dbName))
    }
}
