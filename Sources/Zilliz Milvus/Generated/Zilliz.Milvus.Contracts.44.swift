public import Zilliz_Milvus_Types

extension Zilliz.Milvus.Path.V2.Vectordb {
    public struct ResourceGroups: Sendable {
        package let contract: ZillizMilvusContracts.API
    }
}

extension Zilliz.Milvus.Path.V2.Vectordb {
    public var resourceGroups: Zilliz.Milvus.Path.V2.Vectordb.ResourceGroups { .init(contract: contract) }
}

extension Zilliz.Milvus.Path.V2.Vectordb.ResourceGroups {
    public func create(
        name: String,
        config: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Create.Config? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Create {
        try await self.contract.v2.vectordb.resourceGroups.create(ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Create(name: name, config: config))
    }

    public func alter(
        resourceGroups: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Alter.ResourceGroups
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Alter {
        try await self.contract.v2.vectordb.resourceGroups.alter(ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Alter(resourceGroups: resourceGroups))
    }

    public func describe(
        name: String,
        config: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Describe.Config? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Describe {
        try await self.contract.v2.vectordb.resourceGroups.describe(ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Describe(name: name, config: config))
    }

    public func list() async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.List {
        try await self.contract.v2.vectordb.resourceGroups.list(ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.List())
    }

    public func drop(
        name: String,
        config: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Drop.Config? = nil
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Drop {
        try await self.contract.v2.vectordb.resourceGroups.drop(ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Drop(name: name, config: config))
    }

    public func transferReplica(
        sourceRgName: String,
        targetRgName: String,
        collectionName: String,
        replicaNum: Int64
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.TransferReplica {
        try await self.contract.v2.vectordb.resourceGroups.transferReplica(
            ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.TransferReplica(sourceRgName: sourceRgName, targetRgName: targetRgName, collectionName: collectionName, replicaNum: replicaNum)
        )
    }
}
