public import Zilliz_Milvus_Types

extension Zilliz.Milvus.Path.V2.Vectordb.Jobs {
    public struct Import: Sendable {
        package let contract: ZillizMilvusContracts.API
    }
}

extension Zilliz.Milvus.Path.V2.Vectordb.Jobs {
    public var `import`: Zilliz.Milvus.Path.V2.Vectordb.Jobs.Import { .init(contract: contract) }
}

extension Zilliz.Milvus.Path.V2.Vectordb.Jobs.Import {
    public func create(
        _ headers: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request.CreateHeaders,
        _ request: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request.Create
    ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Create {
        try await self.contract.v2.vectordb.jobs.`import`.create(headers, request)
    }

    public func list(dbName: String? = nil, collectionName: String? = nil) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.List {
        try await self.contract.v2.vectordb.jobs.`import`.list(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request.List(dbName: dbName, collectionName: collectionName))
    }

    public func getProgress(jobId: String) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.GetProgress {
        try await self.contract.v2.vectordb.jobs.`import`.getProgress(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request.GetProgress(jobId: jobId))
    }

    public func describe(jobId: String) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Describe {
        try await self.contract.v2.vectordb.jobs.`import`.describe(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request.Describe(jobId: jobId))
    }

    public func abort(jobId: String) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Abort {
        try await self.contract.v2.vectordb.jobs.`import`.abort(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request.Abort(jobId: jobId))
    }

    public func commit(jobId: String) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Commit {
        try await self.contract.v2.vectordb.jobs.`import`.commit(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request.Commit(jobId: jobId))
    }
}
