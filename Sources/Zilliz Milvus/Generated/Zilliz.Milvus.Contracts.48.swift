public import Zilliz_Milvus_Types

extension Zilliz.Milvus.Path.V2.Vectordb {
    public struct FileResources: Sendable {
        package let contract: ZillizMilvusContracts.API
    }
}

extension Zilliz.Milvus.Path.V2.Vectordb {
    public var fileResources: Zilliz.Milvus.Path.V2.Vectordb.FileResources { .init(contract: contract) }
}

extension Zilliz.Milvus.Path.V2.Vectordb.FileResources {
    public func add(name: String, path: String) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.FileResources.Reply.Add {
        try await self.contract.v2.vectordb.fileResources.add(ZillizMilvusContracts.API.V2.Vectordb.FileResources.Request.Add(name: name, path: path))
    }

    public func list() async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.FileResources.Reply.List {
        try await self.contract.v2.vectordb.fileResources.list(ZillizMilvusContracts.API.V2.Vectordb.FileResources.Request.List())
    }

    public func remove(name: String) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.FileResources.Reply.Remove {
        try await self.contract.v2.vectordb.fileResources.remove(ZillizMilvusContracts.API.V2.Vectordb.FileResources.Request.Remove(name: name))
    }
}
