public import JSON
public import Zilliz_Milvus_Types

extension Zilliz.Milvus.Path.V2.Vectordb {
    public struct Databases: Sendable {
        package let contract: ZillizMilvusContracts.API
    }
}

extension Zilliz.Milvus.Path.V2.Vectordb {
    public var databases: Zilliz.Milvus.Path.V2.Vectordb.Databases { .init(contract: contract) }
}

extension Zilliz.Milvus.Path.V2.Vectordb.Databases {
    public func create(
        dbName: String,
        properties: ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.Create.Properties? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.Create {
        try await self.contract.v2.vectordb.databases.create(ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.Create(dbName: dbName, properties: properties))
    }

    public func list() async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.List {
        try await self.contract.v2.vectordb.databases.list(ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.List())
    }

    public func describe(dbName: String) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.Describe {
        try await self.contract.v2.vectordb.databases.describe(ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.Describe(dbName: dbName))
    }

    public func alter(
        dbName: String,
        properties: ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.Alter.Properties? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.Alter {
        try await self.contract.v2.vectordb.databases.alter(ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.Alter(dbName: dbName, properties: properties))
    }

    public func dropProperties(
        dbName: String,
        propertyKeys: [ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.DropProperties.PropertyKeys]? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.DropProperties {
        try await self.contract.v2.vectordb.databases.dropProperties(ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.DropProperties(dbName: dbName, propertyKeys: propertyKeys))
    }

    public func drop(dbName: String) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.Drop {
        try await self.contract.v2.vectordb.databases.drop(ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.Drop(dbName: dbName))
    }

    public func alterProperties(dbName: String, properties: JSON? = nil) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.AlterProperties {
        try await self.contract.v2.vectordb.databases.alterProperties(ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.AlterProperties(dbName: dbName, properties: properties))
    }
}
