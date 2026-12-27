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

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Snapshot: Snapshot.Interface, Sendable {
        public protocol Interface {
            func describe(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Request.Describe
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.Describe
            func export(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Request.Export
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.Export
            func list(_ request: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Request.List) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.List
            func restoreExternal(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Request.RestoreExternal
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.RestoreExternal
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot: HTTP.Interface {}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Describe: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/jobs/snapshot/describe"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Request.Describe.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.Describe.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.Describe.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Export: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/jobs/snapshot/export"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Request.Export.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.Export.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.Export.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/jobs/snapshot/list"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Request.List.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.List.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.List.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.RestoreExternal: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/jobs/snapshot/restore_external"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Request.RestoreExternal.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.RestoreExternal.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.RestoreExternal.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot {
    public enum Request {}
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Describe: Hashable, Sendable, JSON.Coded {
        @Named("jobId")
        public var jobId: String

        public init(jobId: String) {
            self.jobId = jobId
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Export: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("snapshotName")
        public var snapshotName: String
        @Named("targetS3Path")
        public var targetS3Path: String
        @Named("dbName")
        public var dbName: String?
        @Named("externalSpec")
        public var externalSpec: String?

        public init(collectionName: String, snapshotName: String, targetS3Path: String, dbName: String? = nil, externalSpec: String? = nil) {
            self.collectionName = collectionName
            self.snapshotName = snapshotName
            self.targetS3Path = targetS3Path
            self.dbName = dbName
            self.externalSpec = externalSpec
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("dbName")
        public var dbName: String?
        @Named("collectionName")
        public var collectionName: String?

        public init(dbName: String? = nil, collectionName: String? = nil) {
            self.dbName = dbName
            self.collectionName = collectionName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestoreExternal: Hashable, Sendable, JSON.Coded {
        @Named("targetCollectionName")
        public var targetCollectionName: String
        @Named("snapshotMetadataURI")
        public var snapshotMetadataUri: String
        @Named("dbName")
        public var dbName: String?
        @Named("externalSpec")
        public var externalSpec: String?

        public init(targetCollectionName: String, snapshotMetadataUri: String, dbName: String? = nil, externalSpec: String? = nil) {
            self.targetCollectionName = targetCollectionName
            self.snapshotMetadataUri = snapshotMetadataUri
            self.dbName = dbName
            self.externalSpec = externalSpec
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot {
    public enum Reply {}
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Describe: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var data: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.Describe.Data

        public init(code: Int64, data: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.Describe.Data) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Export: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var data: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.Export.Data

        public init(code: Int64, data: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.Export.Data) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var data: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.List.Data

        public init(code: Int64, data: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.List.Data) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestoreExternal: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var data: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.RestoreExternal.Data

        public init(code: Int64, data: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.RestoreExternal.Data) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.Describe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("jobId")
        public var jobId: Int64
        @Named("snapshotName")
        public var snapshotName: String
        @Named("dbName")
        public var dbName: String
        @Named("collectionName")
        public var collectionName: String
        public var state: String
        public var progress: Int64
        public var reason: String?
        @Named("startTime")
        public var startTime: String?
        @Named("timeCost")
        public var timeCost: Int64?

        public init(
            jobId: Int64,
            snapshotName: String,
            dbName: String,
            collectionName: String,
            state: String,
            progress: Int64,
            reason: String? = nil,
            startTime: String? = nil,
            timeCost: Int64? = nil
        ) {
            self.jobId = jobId
            self.snapshotName = snapshotName
            self.dbName = dbName
            self.collectionName = collectionName
            self.state = state
            self.progress = progress
            self.reason = reason
            self.startTime = startTime
            self.timeCost = timeCost
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.Export {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("snapshotMetadataURI")
        public var snapshotMetadataUri: String

        public init(snapshotMetadataUri: String) {
            self.snapshotMetadataUri = snapshotMetadataUri
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.List.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Records: Hashable, Sendable, JSON.Coded {
        @Named("jobId")
        public var jobId: Int64
        @Named("snapshotName")
        public var snapshotName: String
        @Named("dbName")
        public var dbName: String
        @Named("collectionName")
        public var collectionName: String
        public var state: String
        public var progress: Int64
        public var reason: String?
        @Named("startTime")
        public var startTime: String?
        @Named("timeCost")
        public var timeCost: Int64?

        public init(
            jobId: Int64,
            snapshotName: String,
            dbName: String,
            collectionName: String,
            state: String,
            progress: Int64,
            reason: String? = nil,
            startTime: String? = nil,
            timeCost: Int64? = nil
        ) {
            self.jobId = jobId
            self.snapshotName = snapshotName
            self.dbName = dbName
            self.collectionName = collectionName
            self.state = state
            self.progress = progress
            self.reason = reason
            self.startTime = startTime
            self.timeCost = timeCost
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var records: [ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.List.Data.Records]

        public init(records: [ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.List.Data.Records]) {
            self.records = records
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.RestoreExternal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("jobId")
        public var jobId: Int64

        public init(jobId: Int64) {
            self.jobId = jobId
        }
    }
}
