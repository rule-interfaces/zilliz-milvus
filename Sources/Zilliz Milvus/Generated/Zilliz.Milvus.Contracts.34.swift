public import Zilliz_Milvus_Types

extension Zilliz.Milvus.Path.V2.Vectordb.Collections {
    public struct StructFields: Sendable {
        package let contract: ZillizMilvusContracts.API
    }
}

extension Zilliz.Milvus.Path.V2.Vectordb.Collections {
    public var structFields: Zilliz.Milvus.Path.V2.Vectordb.Collections.StructFields { .init(contract: contract) }
}

extension Zilliz.Milvus.Path.V2.Vectordb.Collections.StructFields {
    public func add(
        collectionName: String,
        schema: ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Request.Add.Schema,
        dbName: String? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Reply.Add {
        try await self.contract.v2.vectordb.collections.structFields.add(
            ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Request.Add(collectionName: collectionName, schema: schema, dbName: dbName)
        )
    }
}
