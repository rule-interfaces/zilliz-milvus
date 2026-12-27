public import Zilliz_Milvus_Types

extension Zilliz.Milvus.Path.V2.Vectordb.Collections {
    public struct Fields: Sendable {
        package let contract: ZillizMilvusContracts.API
    }
}

extension Zilliz.Milvus.Path.V2.Vectordb.Collections {
    public var fields: Zilliz.Milvus.Path.V2.Vectordb.Collections.Fields { .init(contract: contract) }
}

extension Zilliz.Milvus.Path.V2.Vectordb.Collections.Fields {
    public func add(
        collectionName: String,
        schema: Zilliz.Milvus.FieldSchema,
        dbName: String? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Reply.Add {
        try await self.contract.v2.vectordb.collections.fields.add(ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Request.Add(collectionName: collectionName, schema: schema, dbName: dbName))
    }

    public func alterProperties(
        collectionName: String,
        fieldName: String,
        dbName: String? = nil,
        fieldParams: ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Request.AlterProperties.FieldParams? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Reply.AlterProperties {
        try await self.contract.v2.vectordb.collections.fields.alterProperties(
            ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Request.AlterProperties(collectionName: collectionName, fieldName: fieldName, dbName: dbName, fieldParams: fieldParams)
        )
    }

    public func drop(
        collectionName: String,
        dbName: String? = nil,
        fieldName: String? = nil,
        fieldId: Int64? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Reply.Drop {
        try await self.contract.v2.vectordb.collections.fields.drop(
            ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Request.Drop(collectionName: collectionName, dbName: dbName, fieldName: fieldName, fieldId: fieldId)
        )
    }
}
