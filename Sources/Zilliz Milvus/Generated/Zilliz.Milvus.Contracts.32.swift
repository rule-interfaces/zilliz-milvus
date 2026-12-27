public import Zilliz_Milvus_Types

extension Zilliz.Milvus.Path.V2.Vectordb {
    public struct Collections: Sendable {
        package let contract: ZillizMilvusContracts.API
    }
}

extension Zilliz.Milvus.Path.V2.Vectordb {
    public var collections: Zilliz.Milvus.Path.V2.Vectordb.Collections { .init(contract: contract) }
}

extension Zilliz.Milvus.Path.V2.Vectordb.Collections {
    public func list(dbName: String? = nil) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.List {
        try await self.contract.v2.vectordb.collections.list(ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.List(dbName: dbName))
    }

    public func create(_ request: Zilliz.Milvus.CreateCollectionRequest) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Create {
        try await self.contract.v2.vectordb.collections.create(request)
    }

    public func flush(collectionName: String, dbName: String? = nil) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Flush {
        try await self.contract.v2.vectordb.collections.flush(ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Flush(collectionName: collectionName, dbName: dbName))
    }

    public func compact(
        collectionName: String,
        dbName: String? = nil,
        isClustering: Bool? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Compact {
        try await self.contract.v2.vectordb.collections.compact(
            ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Compact(collectionName: collectionName, dbName: dbName, isClustering: isClustering)
        )
    }

    public func getCompactionState(jobId: Int64? = nil) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.GetCompactionState {
        try await self.contract.v2.vectordb.collections.getCompactionState(ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.GetCompactionState(jobId: jobId))
    }

    public func describe(collectionName: String, dbName: String? = nil, partitionNames: [String]? = nil) async throws(Zilliz.Milvus.Failure) -> Zilliz.Milvus.DescribeCollectionResponse {
        try await self.contract.v2.vectordb.collections.describe(
            ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Describe(collectionName: collectionName, dbName: dbName, partitionNames: partitionNames)
        )
    }

    public func drop(
        collectionName: String,
        dbName: String? = nil,
        partitionNames: [String]? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Drop {
        try await self.contract.v2.vectordb.collections.drop(
            ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Drop(collectionName: collectionName, dbName: dbName, partitionNames: partitionNames)
        )
    }

    public func truncate(
        collectionName: String,
        dbName: String? = nil,
        partitionNames: [String]? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Truncate {
        try await self.contract.v2.vectordb.collections.truncate(
            ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Truncate(collectionName: collectionName, dbName: dbName, partitionNames: partitionNames)
        )
    }

    public func has(collectionName: String, dbName: String? = nil, partitionNames: [String]? = nil) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Has {
        try await self.contract.v2.vectordb.collections.has(
            ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Has(collectionName: collectionName, dbName: dbName, partitionNames: partitionNames)
        )
    }

    public func getStats(
        collectionName: String,
        dbName: String? = nil,
        partitionNames: [String]? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.GetStats {
        try await self.contract.v2.vectordb.collections.getStats(
            ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.GetStats(collectionName: collectionName, dbName: dbName, partitionNames: partitionNames)
        )
    }

    public func refreshLoad(
        collectionName: String,
        dbName: String? = nil,
        partitionNames: [String]? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.RefreshLoad {
        try await self.contract.v2.vectordb.collections.refreshLoad(
            ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.RefreshLoad(collectionName: collectionName, dbName: dbName, partitionNames: partitionNames)
        )
    }

    public func alterProperties(
        collectionName: String,
        dbName: String? = nil,
        properties: Zilliz.Milvus.CollectionAlterProperties? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.AlterProperties {
        try await self.contract.v2.vectordb.collections.alterProperties(
            ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AlterProperties(collectionName: collectionName, dbName: dbName, properties: properties)
        )
    }

    public func dropProperties(
        collectionName: String,
        dbName: String? = nil,
        propertyKeys: [ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.DropProperties.PropertyKeys]? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.DropProperties {
        try await self.contract.v2.vectordb.collections.dropProperties(
            ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.DropProperties(collectionName: collectionName, dbName: dbName, propertyKeys: propertyKeys)
        )
    }

    public func rename(
        collectionName: String,
        newCollectionName: String,
        dbName: String? = nil,
        newDbName: String? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Rename {
        try await self.contract.v2.vectordb.collections.rename(
            ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Rename(collectionName: collectionName, newCollectionName: newCollectionName, dbName: dbName, newDbName: newDbName)
        )
    }

    public func load(
        collectionName: String,
        dbName: String? = nil,
        partitionNames: [String]? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Load {
        try await self.contract.v2.vectordb.collections.load(
            ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Load(collectionName: collectionName, dbName: dbName, partitionNames: partitionNames)
        )
    }

    public func release(
        collectionName: String,
        dbName: String? = nil,
        partitionNames: [String]? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Release {
        try await self.contract.v2.vectordb.collections.release(
            ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Release(collectionName: collectionName, dbName: dbName, partitionNames: partitionNames)
        )
    }

    public func getLoadState(
        collectionName: String,
        dbName: String? = nil,
        partitionNames: [String]? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.GetLoadState {
        try await self.contract.v2.vectordb.collections.getLoadState(
            ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.GetLoadState(collectionName: collectionName, dbName: dbName, partitionNames: partitionNames)
        )
    }

    public func addFunction(
        collectionName: String,
        function: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AddFunction.Function,
        dbName: String? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.AddFunction {
        try await self.contract.v2.vectordb.collections.addFunction(
            ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AddFunction(collectionName: collectionName, function: function, dbName: dbName)
        )
    }

    public func alterFunction(
        collectionName: String,
        functionName: String,
        function: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AlterFunction.Function,
        dbName: String? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.AlterFunction {
        try await self.contract.v2.vectordb.collections.alterFunction(
            ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AlterFunction(collectionName: collectionName, functionName: functionName, function: function, dbName: dbName)
        )
    }

    public func dropFunction(
        collectionName: String,
        functionName: String,
        dbName: String? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.DropFunction {
        try await self.contract.v2.vectordb.collections.dropFunction(
            ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.DropFunction(collectionName: collectionName, functionName: functionName, dbName: dbName)
        )
    }

    public func addFunctionField(
        collectionName: String,
        function: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AddFunctionField.Function,
        outputField: Zilliz.Milvus.FieldSchema,
        dbName: String? = nil,
        indexParams: Zilliz.Milvus.FunctionFieldIndexParams? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.AddFunctionField {
        try await self.contract.v2.vectordb.collections.addFunctionField(
            ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AddFunctionField(
                collectionName: collectionName,
                function: function,
                outputField: outputField,
                dbName: dbName,
                indexParams: indexParams
            )
        )
    }

    public func dropFunctionField(
        collectionName: String,
        functionName: String,
        dbName: String? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.DropFunctionField {
        try await self.contract.v2.vectordb.collections.dropFunctionField(
            ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.DropFunctionField(collectionName: collectionName, functionName: functionName, dbName: dbName)
        )
    }
}
