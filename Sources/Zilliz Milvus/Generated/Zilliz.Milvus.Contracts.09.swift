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
    public struct ExternalCollection: ExternalCollection.Interface, Sendable {
        public protocol Interface {
            func refresh(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Request.Refresh
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.Refresh
            func describe(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Request.Describe
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.Describe
            func list(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Request.List
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.List
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection: HTTP.Interface {}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Refresh: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/jobs/external_collection/refresh"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Request.Refresh.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.Refresh.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.Refresh.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Describe: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/jobs/external_collection/describe"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Request.Describe.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.Describe.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.Describe.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/jobs/external_collection/list"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Request.List.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.List.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.List.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection {
    public enum Request {}
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refresh: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("dbName")
        public var dbName: String?
        @Named("externalSource")
        public var externalSource: String?
        @Named("externalSpec")
        public var externalSpec: String?

        public init(collectionName: String, dbName: String? = nil, externalSource: String? = nil, externalSpec: String? = nil) {
            self.collectionName = collectionName
            self.dbName = dbName
            self.externalSource = externalSource
            self.externalSpec = externalSpec
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Describe: Hashable, Sendable, JSON.Coded {
        @Named("jobId")
        public var jobId: Int64

        public init(jobId: Int64) {
            self.jobId = jobId
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Request {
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

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection {
    public enum Reply {}
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refresh: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.Refresh.Data?

        public init(code: Int64? = nil, data: ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.Refresh.Data? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Describe: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.Describe.Data?

        public init(code: Int64? = nil, data: ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.Describe.Data? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.List.Data?

        public init(code: Int64? = nil, data: ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.List.Data? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.Refresh {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("jobId")
        public var jobId: Int64?

        public init(jobId: Int64? = nil) {
            self.jobId = jobId
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.Describe.Data.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RefreshPending": .refreshPending
            case "RefreshInProgress": .refreshInProgress
            case "RefreshCompleted": .refreshCompleted
            case "RefreshFailed": .refreshFailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .refreshPending: "RefreshPending"
        case .refreshInProgress: "RefreshInProgress"
        case .refreshCompleted: "RefreshCompleted"
        case .refreshFailed: "RefreshFailed"
        case .other(let value): value
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.Describe.Data {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case refreshPending
        case refreshInProgress
        case refreshCompleted
        case refreshFailed
        case other(String)
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.Describe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("jobId")
        public var jobId: Int64?
        @Named("collectionName")
        public var collectionName: String?
        public var state: ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.Describe.Data.State?
        public var progress: Int64?
        @Named("externalSource")
        public var externalSource: String?
        @Named("startTime")
        public var startTime: Int64?
        @Named("endTime")
        public var endTime: Int64?
        public var reason: String?

        public init(
            jobId: Int64? = nil,
            collectionName: String? = nil,
            state: ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.Describe.Data.State? = nil,
            progress: Int64? = nil,
            externalSource: String? = nil,
            startTime: Int64? = nil,
            endTime: Int64? = nil,
            reason: String? = nil
        ) {
            self.jobId = jobId
            self.collectionName = collectionName
            self.state = state
            self.progress = progress
            self.externalSource = externalSource
            self.startTime = startTime
            self.endTime = endTime
            self.reason = reason
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.List.Data.Records.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RefreshPending": .refreshPending
            case "RefreshInProgress": .refreshInProgress
            case "RefreshCompleted": .refreshCompleted
            case "RefreshFailed": .refreshFailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .refreshPending: "RefreshPending"
        case .refreshInProgress: "RefreshInProgress"
        case .refreshCompleted: "RefreshCompleted"
        case .refreshFailed: "RefreshFailed"
        case .other(let value): value
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.List.Data.Records {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case refreshPending
        case refreshInProgress
        case refreshCompleted
        case refreshFailed
        case other(String)
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.List.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Records: Hashable, Sendable, JSON.Coded {
        @Named("jobId")
        public var jobId: Int64?
        @Named("collectionName")
        public var collectionName: String?
        public var state: ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.List.Data.Records.State?
        public var progress: Int64?
        @Named("externalSource")
        public var externalSource: String?
        @Named("startTime")
        public var startTime: Int64?
        @Named("endTime")
        public var endTime: Int64?
        public var reason: String?

        public init(
            jobId: Int64? = nil,
            collectionName: String? = nil,
            state: ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.List.Data.Records.State? = nil,
            progress: Int64? = nil,
            externalSource: String? = nil,
            startTime: Int64? = nil,
            endTime: Int64? = nil,
            reason: String? = nil
        ) {
            self.jobId = jobId
            self.collectionName = collectionName
            self.state = state
            self.progress = progress
            self.externalSource = externalSource
            self.startTime = startTime
            self.endTime = endTime
            self.reason = reason
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var records: [ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.List.Data.Records]?

        public init(records: [ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.List.Data.Records]? = nil) {
            self.records = records
        }
    }
}
