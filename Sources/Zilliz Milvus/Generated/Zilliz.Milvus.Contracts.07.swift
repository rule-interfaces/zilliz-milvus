import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Zilliz_Milvus_Types

extension ZillizMilvusContracts.API.V2.Vectordb {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Collections: Collections.Interface, Sendable {
        public protocol Interface {
            var fields: ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields { get }
            var structFields: ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields { get }
            func list(_ request: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.List) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.List
            func create(_ request: Zilliz.Milvus.CreateCollectionRequest) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Create
            func flush(_ request: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Flush) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Flush
            func compact(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Compact
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Compact
            func getCompactionState(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.GetCompactionState
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.GetCompactionState
            func describe(_ request: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Describe) async throws(Zilliz.Milvus.Failure) -> Zilliz.Milvus.DescribeCollectionResponse
            func drop(_ request: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Drop) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Drop
            func truncate(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Truncate
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Truncate
            func has(_ request: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Has) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Has
            func getStats(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.GetStats
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.GetStats
            func refreshLoad(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.RefreshLoad
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.RefreshLoad
            func alterProperties(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AlterProperties
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.AlterProperties
            func dropProperties(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.DropProperties
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.DropProperties
            func rename(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Rename
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Rename
            func load(_ request: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Load) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Load
            func release(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Release
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Release
            func getLoadState(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.GetLoadState
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.GetLoadState
            func addFunction(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AddFunction
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.AddFunction
            func alterFunction(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AlterFunction
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.AlterFunction
            func dropFunction(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.DropFunction
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.DropFunction
            func addFunctionField(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AddFunctionField
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.AddFunctionField
            func dropFunctionField(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.DropFunctionField
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.DropFunctionField
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections: HTTP.Interface {}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/collections/list"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.List.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.List.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.List.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/collections/create"
        HTTP.Body.json(Zilliz.Milvus.CreateCollectionRequest.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Create.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Create.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Flush: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/collections/flush"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Flush.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Flush.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Flush.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Compact: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/collections/compact"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Compact.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Compact.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Compact.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.GetCompactionState: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/collections/get_compaction_state"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.GetCompactionState.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.GetCompactionState.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.GetCompactionState.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Describe: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/collections/describe"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Describe.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Zilliz.Milvus.DescribeCollectionResponse.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Zilliz.Milvus.DescribeCollectionResponse.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Drop: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/collections/drop"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Drop.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Drop.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Drop.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Truncate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/collections/truncate"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Truncate.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Truncate.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Truncate.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Has: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/collections/has"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Has.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Has.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Has.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.GetStats: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/collections/get_stats"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.GetStats.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.GetStats.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.GetStats.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.RefreshLoad: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/collections/refresh_load"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.RefreshLoad.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.RefreshLoad.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.RefreshLoad.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.AlterProperties: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/collections/alter_properties"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AlterProperties.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.AlterProperties.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.AlterProperties.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.DropProperties: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/collections/drop_properties"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.DropProperties.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.DropProperties.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.DropProperties.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Rename: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/collections/rename"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Rename.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Rename.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Rename.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Load: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/collections/load"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Load.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Load.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Load.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Release: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/collections/release"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Release.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Release.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Release.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.GetLoadState: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/collections/get_load_state"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.GetLoadState.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.GetLoadState.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.GetLoadState.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.AddFunction: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/collections/add_function"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AddFunction.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.AddFunction.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.AddFunction.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.AlterFunction: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/collections/alter_function"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AlterFunction.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.AlterFunction.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.AlterFunction.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.DropFunction: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/collections/drop_function"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.DropFunction.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.DropFunction.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.DropFunction.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.AddFunctionField: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/collections/add_function_field"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AddFunctionField.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.AddFunctionField.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.AddFunctionField.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.DropFunctionField: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/collections/drop_function_field"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.DropFunctionField.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.DropFunctionField.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.DropFunctionField.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections {
    public enum Request {}
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("dbName")
        public var dbName: String?

        public init(dbName: String? = nil) {
            self.dbName = dbName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Flush: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("dbName")
        public var dbName: String?

        public init(collectionName: String, dbName: String? = nil) {
            self.collectionName = collectionName
            self.dbName = dbName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Compact: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("dbName")
        public var dbName: String?
        @Named("isClustering")
        public var isClustering: Bool?

        public init(collectionName: String, dbName: String? = nil, isClustering: Bool? = nil) {
            self.collectionName = collectionName
            self.dbName = dbName
            self.isClustering = isClustering
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetCompactionState: Hashable, Sendable, JSON.Coded {
        @Named("jobID")
        public var jobId: Int64?

        public init(jobId: Int64? = nil) {
            self.jobId = jobId
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Describe: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("dbName")
        public var dbName: String?
        @Named("partitionNames")
        public var partitionNames: [String]?

        public init(collectionName: String, dbName: String? = nil, partitionNames: [String]? = nil) {
            self.collectionName = collectionName
            self.dbName = dbName
            self.partitionNames = partitionNames
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Drop: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("dbName")
        public var dbName: String?
        @Named("partitionNames")
        public var partitionNames: [String]?

        public init(collectionName: String, dbName: String? = nil, partitionNames: [String]? = nil) {
            self.collectionName = collectionName
            self.dbName = dbName
            self.partitionNames = partitionNames
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Truncate: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("dbName")
        public var dbName: String?
        @Named("partitionNames")
        public var partitionNames: [String]?

        public init(collectionName: String, dbName: String? = nil, partitionNames: [String]? = nil) {
            self.collectionName = collectionName
            self.dbName = dbName
            self.partitionNames = partitionNames
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Has: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("dbName")
        public var dbName: String?
        @Named("partitionNames")
        public var partitionNames: [String]?

        public init(collectionName: String, dbName: String? = nil, partitionNames: [String]? = nil) {
            self.collectionName = collectionName
            self.dbName = dbName
            self.partitionNames = partitionNames
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetStats: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("dbName")
        public var dbName: String?
        @Named("partitionNames")
        public var partitionNames: [String]?

        public init(collectionName: String, dbName: String? = nil, partitionNames: [String]? = nil) {
            self.collectionName = collectionName
            self.dbName = dbName
            self.partitionNames = partitionNames
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefreshLoad: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("dbName")
        public var dbName: String?
        @Named("partitionNames")
        public var partitionNames: [String]?

        public init(collectionName: String, dbName: String? = nil, partitionNames: [String]? = nil) {
            self.collectionName = collectionName
            self.dbName = dbName
            self.partitionNames = partitionNames
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlterProperties: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("dbName")
        public var dbName: String?
        public var properties: Zilliz.Milvus.CollectionAlterProperties?

        public init(collectionName: String, dbName: String? = nil, properties: Zilliz.Milvus.CollectionAlterProperties? = nil) {
            self.collectionName = collectionName
            self.dbName = dbName
            self.properties = properties
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DropProperties: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("dbName")
        public var dbName: String?
        @Named("propertyKeys")
        public var propertyKeys: [ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.DropProperties.PropertyKeys]?

        public init(collectionName: String, dbName: String? = nil, propertyKeys: [ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.DropProperties.PropertyKeys]? = nil) {
            self.collectionName = collectionName
            self.dbName = dbName
            self.propertyKeys = propertyKeys
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rename: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("newCollectionName")
        public var newCollectionName: String
        @Named("dbName")
        public var dbName: String?
        @Named("newDbName")
        public var newDbName: String?

        public init(collectionName: String, newCollectionName: String, dbName: String? = nil, newDbName: String? = nil) {
            self.collectionName = collectionName
            self.newCollectionName = newCollectionName
            self.dbName = dbName
            self.newDbName = newDbName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Load: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("dbName")
        public var dbName: String?
        @Named("partitionNames")
        public var partitionNames: [String]?

        public init(collectionName: String, dbName: String? = nil, partitionNames: [String]? = nil) {
            self.collectionName = collectionName
            self.dbName = dbName
            self.partitionNames = partitionNames
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Release: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("dbName")
        public var dbName: String?
        @Named("partitionNames")
        public var partitionNames: [String]?

        public init(collectionName: String, dbName: String? = nil, partitionNames: [String]? = nil) {
            self.collectionName = collectionName
            self.dbName = dbName
            self.partitionNames = partitionNames
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetLoadState: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("dbName")
        public var dbName: String?
        @Named("partitionNames")
        public var partitionNames: [String]?

        public init(collectionName: String, dbName: String? = nil, partitionNames: [String]? = nil) {
            self.collectionName = collectionName
            self.dbName = dbName
            self.partitionNames = partitionNames
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddFunction: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        public var function: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AddFunction.Function
        @Named("dbName")
        public var dbName: String?

        public init(collectionName: String, function: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AddFunction.Function, dbName: String? = nil) {
            self.collectionName = collectionName
            self.function = function
            self.dbName = dbName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlterFunction: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("functionName")
        public var functionName: String
        public var function: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AlterFunction.Function
        @Named("dbName")
        public var dbName: String?

        public init(collectionName: String, functionName: String, function: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AlterFunction.Function, dbName: String? = nil) {
            self.collectionName = collectionName
            self.functionName = functionName
            self.function = function
            self.dbName = dbName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DropFunction: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("FunctionName")
        public var functionName: String
        @Named("dbName")
        public var dbName: String?

        public init(collectionName: String, functionName: String, dbName: String? = nil) {
            self.collectionName = collectionName
            self.functionName = functionName
            self.dbName = dbName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddFunctionField: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        public var function: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AddFunctionField.Function
        @Named("outputField")
        public var outputField: Zilliz.Milvus.FieldSchema
        @Named("dbName")
        public var dbName: String?
        @Named("indexParams")
        public var indexParams: Zilliz.Milvus.FunctionFieldIndexParams?

        public init(
            collectionName: String,
            function: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AddFunctionField.Function,
            outputField: Zilliz.Milvus.FieldSchema,
            dbName: String? = nil,
            indexParams: Zilliz.Milvus.FunctionFieldIndexParams? = nil
        ) {
            self.collectionName = collectionName
            self.function = function
            self.outputField = outputField
            self.dbName = dbName
            self.indexParams = indexParams
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DropFunctionField: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("functionName")
        public var functionName: String
        @Named("dbName")
        public var dbName: String?

        public init(collectionName: String, functionName: String, dbName: String? = nil) {
            self.collectionName = collectionName
            self.functionName = functionName
            self.dbName = dbName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections {
    public enum Reply {}
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: [String]?

        public init(code: Int64? = nil, data: [String]? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Flush: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Compact: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Compact.Data?

        public init(code: Int64? = nil, data: ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Compact.Data? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetCompactionState: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.GetCompactionState.Data?

        public init(code: Int64? = nil, data: ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.GetCompactionState.Data? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Drop: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Truncate: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Has: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Has.Data?

        public init(code: Int64? = nil, data: ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Has.Data? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetStats: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.GetStats.Data?

        public init(code: Int64? = nil, data: ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.GetStats.Data? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefreshLoad: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlterProperties: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DropProperties: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rename: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Load: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Release: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetLoadState: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.GetLoadState.Data?

        public init(code: Int64? = nil, data: ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.GetLoadState.Data? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddFunction: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlterFunction: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DropFunction: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddFunctionField: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DropFunctionField: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Compact {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("compactionID")
        public var compactionId: Int64?

        public init(compactionId: Int64? = nil) {
            self.compactionId = compactionId
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.GetCompactionState {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("compactionID")
        public var compactionId: Int64?
        public var state: String?
        @Named("executingPlanNumber")
        public var executingPlanNumber: Double?
        @Named("timeoutPlanNumber")
        public var timeoutPlanNumber: Double?
        @Named("completedPlanNumber")
        public var completedPlanNumber: Double?

        public init(compactionId: Int64? = nil, state: String? = nil, executingPlanNumber: Double? = nil, timeoutPlanNumber: Double? = nil, completedPlanNumber: Double? = nil) {
            self.compactionId = compactionId
            self.state = state
            self.executingPlanNumber = executingPlanNumber
            self.timeoutPlanNumber = timeoutPlanNumber
            self.completedPlanNumber = completedPlanNumber
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Has {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var has: Bool?

        public init(has: Bool? = nil) {
            self.has = has
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.GetStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("rowCount")
        public var rowCount: Int64?

        public init(rowCount: Int64? = nil) {
            self.rowCount = rowCount
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.DropProperties.PropertyKeys {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "collection.ttl.seconds": .collectionTtlSeconds
            case "collection.autocompaction.enabled": .collectionAutocompactionEnabled
            case "collection.description": .collectionDescription
            case "collection.on.truncating": .collectionOnTruncating
            case "collection.function.allowInsertNonBM25FunctionOutputs": .collectionFunctionAllowInsertNonBm25FunctionOutputs
            case "collection.insertRate.max.mb": .collectionInsertRateMaxMb
            case "collection.insertRate.min.mb": .collectionInsertRateMinMb
            case "collection.deleteRate.max.mb": .collectionDeleteRateMaxMb
            case "collection.deleteRate.min.mb": .collectionDeleteRateMinMb
            case "collection.bulkLoadRate.max.mb": .collectionBulkLoadRateMaxMb
            case "collection.bulkLoadRate.min.mb": .collectionBulkLoadRateMinMb
            case "collection.queryRate.max.qps": .collectionQueryRateMaxQps
            case "collection.queryRate.min.qps": .collectionQueryRateMinQps
            case "collection.searchRate.max.vps": .collectionSearchRateMaxVps
            case "collection.searchRate.min.vps": .collectionSearchRateMinVps
            case "collection.diskProtection.diskQuota.mb": .collectionDiskProtectionDiskQuotaMb
            case "collection.replica.number": .collectionReplicaNumber
            case "collection.resource_groups": .collectionResourceGroups
            case "mmap.enabled": .mmapEnabled
            case "partitionkey.isolation": .partitionkeyIsolation
            case "ttl_field": .ttlField
            case "warmup.scalarField": .warmupScalarField
            case "warmup.scalarIndex": .warmupScalarIndex
            case "warmup.vectorField": .warmupVectorField
            case "warmup.vectorIndex": .warmupVectorIndex
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .collectionTtlSeconds: "collection.ttl.seconds"
        case .collectionAutocompactionEnabled: "collection.autocompaction.enabled"
        case .collectionDescription: "collection.description"
        case .collectionOnTruncating: "collection.on.truncating"
        case .collectionFunctionAllowInsertNonBm25FunctionOutputs: "collection.function.allowInsertNonBM25FunctionOutputs"
        case .collectionInsertRateMaxMb: "collection.insertRate.max.mb"
        case .collectionInsertRateMinMb: "collection.insertRate.min.mb"
        case .collectionDeleteRateMaxMb: "collection.deleteRate.max.mb"
        case .collectionDeleteRateMinMb: "collection.deleteRate.min.mb"
        case .collectionBulkLoadRateMaxMb: "collection.bulkLoadRate.max.mb"
        case .collectionBulkLoadRateMinMb: "collection.bulkLoadRate.min.mb"
        case .collectionQueryRateMaxQps: "collection.queryRate.max.qps"
        case .collectionQueryRateMinQps: "collection.queryRate.min.qps"
        case .collectionSearchRateMaxVps: "collection.searchRate.max.vps"
        case .collectionSearchRateMinVps: "collection.searchRate.min.vps"
        case .collectionDiskProtectionDiskQuotaMb: "collection.diskProtection.diskQuota.mb"
        case .collectionReplicaNumber: "collection.replica.number"
        case .collectionResourceGroups: "collection.resource_groups"
        case .mmapEnabled: "mmap.enabled"
        case .partitionkeyIsolation: "partitionkey.isolation"
        case .ttlField: "ttl_field"
        case .warmupScalarField: "warmup.scalarField"
        case .warmupScalarIndex: "warmup.scalarIndex"
        case .warmupVectorField: "warmup.vectorField"
        case .warmupVectorIndex: "warmup.vectorIndex"
        case .other(let value): value
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.DropProperties {
    public enum PropertyKeys: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case collectionTtlSeconds
        case collectionAutocompactionEnabled
        case collectionDescription
        case collectionOnTruncating
        case collectionFunctionAllowInsertNonBm25FunctionOutputs
        case collectionInsertRateMaxMb
        case collectionInsertRateMinMb
        case collectionDeleteRateMaxMb
        case collectionDeleteRateMinMb
        case collectionBulkLoadRateMaxMb
        case collectionBulkLoadRateMinMb
        case collectionQueryRateMaxQps
        case collectionQueryRateMinQps
        case collectionSearchRateMaxVps
        case collectionSearchRateMinVps
        case collectionDiskProtectionDiskQuotaMb
        case collectionReplicaNumber
        case collectionResourceGroups
        case mmapEnabled
        case partitionkeyIsolation
        case ttlField
        case warmupScalarField
        case warmupScalarIndex
        case warmupVectorField
        case warmupVectorIndex
        case other(String)
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.GetLoadState {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("loadState")
        public var loadState: String?
        @Named("loadProgress")
        public var loadProgress: Int64?

        public init(loadState: String? = nil, loadProgress: Int64? = nil) {
            self.loadState = loadState
            self.loadProgress = loadProgress
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AddFunction.Function.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BM25": .bm25
            case "TEXTEMBEDDING": .textembedding
            case "RERANK": .rerank
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bm25: "BM25"
        case .textembedding: "TEXTEMBEDDING"
        case .rerank: "RERANK"
        case .other(let value): value
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AddFunction.Function {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bm25
        case textembedding
        case rerank
        case other(String)
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AddFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Function: Hashable, Sendable, JSON.Coded {
        @Named("inputFieldNames")
        public var inputFieldNames: [String]
        public var name: String
        @Named("outputFieldNames")
        public var outputFieldNames: [String]
        public var type: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AddFunction.Function.TypeValue
        public var description: String?
        public var params: JSON?

        public init(
            inputFieldNames: [String],
            name: String,
            outputFieldNames: [String],
            type: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AddFunction.Function.TypeValue,
            description: String? = nil,
            params: JSON? = nil
        ) {
            self.inputFieldNames = inputFieldNames
            self.name = name
            self.outputFieldNames = outputFieldNames
            self.type = type
            self.description = description
            self.params = params
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AlterFunction.Function.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BM25": .bm25
            case "TEXTEMBEDDING": .textembedding
            case "RERANK": .rerank
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bm25: "BM25"
        case .textembedding: "TEXTEMBEDDING"
        case .rerank: "RERANK"
        case .other(let value): value
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AlterFunction.Function {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bm25
        case textembedding
        case rerank
        case other(String)
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AlterFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Function: Hashable, Sendable, JSON.Coded {
        @Named("inputFieldNames")
        public var inputFieldNames: [String]
        public var name: String
        @Named("outputFieldNames")
        public var outputFieldNames: [String]
        public var type: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AlterFunction.Function.TypeValue
        public var description: String?
        public var params: JSON?

        public init(
            inputFieldNames: [String],
            name: String,
            outputFieldNames: [String],
            type: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AlterFunction.Function.TypeValue,
            description: String? = nil,
            params: JSON? = nil
        ) {
            self.inputFieldNames = inputFieldNames
            self.name = name
            self.outputFieldNames = outputFieldNames
            self.type = type
            self.description = description
            self.params = params
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AddFunctionField.Function.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BM25": .bm25
            case "TEXTEMBEDDING": .textembedding
            case "RERANK": .rerank
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bm25: "BM25"
        case .textembedding: "TEXTEMBEDDING"
        case .rerank: "RERANK"
        case .other(let value): value
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AddFunctionField.Function {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bm25
        case textembedding
        case rerank
        case other(String)
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AddFunctionField {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Function: Hashable, Sendable, JSON.Coded {
        @Named("inputFieldNames")
        public var inputFieldNames: [String]
        public var name: String
        @Named("outputFieldNames")
        public var outputFieldNames: [String]
        public var type: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AddFunctionField.Function.TypeValue
        public var description: String?
        public var params: JSON?

        public init(
            inputFieldNames: [String],
            name: String,
            outputFieldNames: [String],
            type: ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AddFunctionField.Function.TypeValue,
            description: String? = nil,
            params: JSON? = nil
        ) {
            self.inputFieldNames = inputFieldNames
            self.name = name
            self.outputFieldNames = outputFieldNames
            self.type = type
            self.description = description
            self.params = params
        }
    }
}
