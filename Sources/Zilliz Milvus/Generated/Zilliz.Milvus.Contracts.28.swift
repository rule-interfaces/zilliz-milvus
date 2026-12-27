public import Zilliz_Milvus_Types

extension Zilliz.Milvus.Path.V1.Vector {
    public struct Collections: Sendable {
        package let contract: ZillizMilvusContracts.API
    }
}

extension Zilliz.Milvus.Path.V1.Vector {
    public var collections: Zilliz.Milvus.Path.V1.Vector.Collections { .init(contract: contract) }
}

extension Zilliz.Milvus.Path.V1.Vector.Collections {
    public func list(dbName: String? = nil) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V1.Vector.Collections.Reply.List {
        try await self.contract.v1.vector.collections.list(ZillizMilvusContracts.API.V1.Vector.Collections.Request.ListQuery(dbName: dbName))
    }

    public func create(
        collectionName: String,
        dimension: Int64,
        dbName: String? = nil,
        metricType: ZillizMilvusContracts.API.V1.Vector.Collections.Request.Create.MetricType? = nil,
        primaryField: String? = nil,
        vectorField: String? = nil,
        description: String? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V1.Vector.Collections.Reply.Create {
        try await self.contract.v1.vector.collections.create(
            ZillizMilvusContracts.API.V1.Vector.Collections.Request.Create(
                collectionName: collectionName,
                dimension: dimension,
                dbName: dbName,
                metricType: metricType,
                primaryField: primaryField,
                vectorField: vectorField,
                description: description
            )
        )
    }

    public func describe(collectionName: String, dbName: String? = nil) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V1.Vector.Collections.Reply.Describe {
        try await self.contract.v1.vector.collections.describe(ZillizMilvusContracts.API.V1.Vector.Collections.Request.DescribeQuery(collectionName: collectionName, dbName: dbName))
    }

    public func drop(collectionName: String, dbName: String? = nil) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V1.Vector.Collections.Reply.Drop {
        try await self.contract.v1.vector.collections.drop(ZillizMilvusContracts.API.V1.Vector.Collections.Request.Drop(collectionName: collectionName, dbName: dbName))
    }
}
