import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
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
    public struct Import: Import.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request.CreateHeaders,
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request.Create
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Create
            func list(_ request: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request.List) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.List
            func getProgress(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request.GetProgress
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.GetProgress
            func describe(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request.Describe
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Describe
            func abort(_ request: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request.Abort) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Abort
            func commit(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request.Commit
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Commit
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import: HTTP.Interface {}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/jobs/import/create"
        HTTP.Header.record(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request.CreateHeaders.self)
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Create.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Create.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/jobs/import/list"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request.List.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.List.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.List.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.GetProgress: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/jobs/import/get_progress"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request.GetProgress.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.GetProgress.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.GetProgress.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Describe: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/jobs/import/describe"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request.Describe.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Describe.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Describe.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Abort: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/jobs/import/abort"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request.Abort.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Abort.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Abort.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Commit: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/jobs/import/commit"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request.Commit.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Commit.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Commit.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import {
    public enum Request {}
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        public var files: [[String]]
        @Named("dbName")
        public var dbName: String?
        @Named("partitionName")
        public var partitionName: String?
        public var options: [String: JSON]?

        public init(collectionName: String, files: [[String]], dbName: String? = nil, partitionName: String? = nil, options: [String: JSON]? = nil) {
            self.collectionName = collectionName
            self.files = files
            self.dbName = dbName
            self.partitionName = partitionName
            self.options = options
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request {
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

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetProgress: Hashable, Sendable, JSON.Coded {
        @Named("jobId")
        public var jobId: String

        public init(jobId: String) {
            self.jobId = jobId
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Describe: Hashable, Sendable, JSON.Coded {
        @Named("jobId")
        public var jobId: String

        public init(jobId: String) {
            self.jobId = jobId
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Abort: Hashable, Sendable, JSON.Coded {
        @Named("jobId")
        public var jobId: String

        public init(jobId: String) {
            self.jobId = jobId
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Commit: Hashable, Sendable, JSON.Coded {
        @Named("jobId")
        public var jobId: String

        public init(jobId: String) {
            self.jobId = jobId
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import {
    public enum Reply {}
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: Int32?
        public var data: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Create.Data?

        public init(code: Int32? = nil, data: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Create.Data? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var code: Int32?
        public var data: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.List.Data?

        public init(code: Int32? = nil, data: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.List.Data? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetProgress: Hashable, Sendable, JSON.Coded {
        public var code: Int32?
        public var data: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.GetProgress.Data?

        public init(code: Int32? = nil, data: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.GetProgress.Data? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Describe: Hashable, Sendable, JSON.Coded {
        public var code: Int32?
        public var data: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Describe.Data?

        public init(code: Int32? = nil, data: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Describe.Data? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Abort: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var data: JSON

        public init(code: Int64, data: JSON) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Commit: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var data: JSON

        public init(code: Int64, data: JSON) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("jobId")
        public var jobId: String?

        public init(jobId: String? = nil) {
            self.jobId = jobId
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.List.Data.Records.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Pending": .pending
            case "Importing": .importing
            case "Completed": .completed
            case "Failed": .failed
            case "Cancel": .cancel
            case "Scheduler": .scheduler
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "Pending"
        case .importing: "Importing"
        case .completed: "Completed"
        case .failed: "Failed"
        case .cancel: "Cancel"
        case .scheduler: "Scheduler"
        case .other(let value): value
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.List.Data.Records {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case importing
        case completed
        case failed
        case cancel
        case scheduler
        case other(String)
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.List.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Records: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String?
        @Named("jobId")
        public var jobId: String?
        public var state: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.List.Data.Records.State?

        public init(collectionName: String? = nil, jobId: String? = nil, state: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.List.Data.Records.State? = nil) {
            self.collectionName = collectionName
            self.jobId = jobId
            self.state = state
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var records: [ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.List.Data.Records]?
        public var count: Int32?
        @Named("currentPage")
        public var currentPage: Int32?
        @Named("pageSize")
        public var pageSize: Int32?

        public init(records: [ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.List.Data.Records]? = nil, count: Int32? = nil, currentPage: Int32? = nil, pageSize: Int32? = nil) {
            self.records = records
            self.count = count
            self.currentPage = currentPage
            self.pageSize = pageSize
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.GetProgress.Data.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Pending": .pending
            case "Importing": .importing
            case "Completed": .completed
            case "Failed": .failed
            case "Cancel": .cancel
            case "Scheduler": .scheduler
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "Pending"
        case .importing: "Importing"
        case .completed: "Completed"
        case .failed: "Failed"
        case .cancel: "Cancel"
        case .scheduler: "Scheduler"
        case .other(let value): value
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.GetProgress.Data.Details.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Pending": .pending
            case "Importing": .importing
            case "Completed": .completed
            case "Failed": .failed
            case "Cancel": .cancel
            case "Scheduler": .scheduler
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "Pending"
        case .importing: "Importing"
        case .completed: "Completed"
        case .failed: "Failed"
        case .cancel: "Cancel"
        case .scheduler: "Scheduler"
        case .other(let value): value
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.GetProgress.Data.Details {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case importing
        case completed
        case failed
        case cancel
        case scheduler
        case other(String)
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.GetProgress.Data {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case importing
        case completed
        case failed
        case cancel
        case scheduler
        case other(String)
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.GetProgress.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details: Hashable, Sendable, JSON.Coded {
        @Named("fileName")
        public var fileName: String?
        @Named("fileSize")
        public var fileSize: Int64?
        public var state: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.GetProgress.Data.Details.State?
        public var progress: Int32?
        @Named("completeTime")
        public var completeTime: String?
        public var reason: String?
        @Named("totalRows")
        public var totalRows: Int64?

        public init(
            fileName: String? = nil,
            fileSize: Int64? = nil,
            state: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.GetProgress.Data.Details.State? = nil,
            progress: Int32? = nil,
            completeTime: String? = nil,
            reason: String? = nil,
            totalRows: Int64? = nil
        ) {
            self.fileName = fileName
            self.fileSize = fileSize
            self.state = state
            self.progress = progress
            self.completeTime = completeTime
            self.reason = reason
            self.totalRows = totalRows
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.GetProgress {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("jobId")
        public var jobId: String?
        @Named("collectionName")
        public var collectionName: String?
        @Named("fileName")
        public var fileName: String?
        @Named("fileSize")
        public var fileSize: Int64?
        public var state: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.GetProgress.Data.State?
        public var progress: Int32?
        @Named("completeTime")
        public var completeTime: String?
        public var reason: String?
        @Named("totalRows")
        public var totalRows: Int64?
        public var details: [ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.GetProgress.Data.Details]?

        public init(
            jobId: String? = nil,
            collectionName: String? = nil,
            fileName: String? = nil,
            fileSize: Int64? = nil,
            state: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.GetProgress.Data.State? = nil,
            progress: Int32? = nil,
            completeTime: String? = nil,
            reason: String? = nil,
            totalRows: Int64? = nil,
            details: [ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.GetProgress.Data.Details]? = nil
        ) {
            self.jobId = jobId
            self.collectionName = collectionName
            self.fileName = fileName
            self.fileSize = fileSize
            self.state = state
            self.progress = progress
            self.completeTime = completeTime
            self.reason = reason
            self.totalRows = totalRows
            self.details = details
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Describe.Data.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Pending": .pending
            case "Importing": .importing
            case "Completed": .completed
            case "Failed": .failed
            case "Cancel": .cancel
            case "Scheduler": .scheduler
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "Pending"
        case .importing: "Importing"
        case .completed: "Completed"
        case .failed: "Failed"
        case .cancel: "Cancel"
        case .scheduler: "Scheduler"
        case .other(let value): value
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Describe.Data.Details.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Pending": .pending
            case "Importing": .importing
            case "Completed": .completed
            case "Failed": .failed
            case "Cancel": .cancel
            case "Scheduler": .scheduler
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "Pending"
        case .importing: "Importing"
        case .completed: "Completed"
        case .failed: "Failed"
        case .cancel: "Cancel"
        case .scheduler: "Scheduler"
        case .other(let value): value
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Describe.Data.Details {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case importing
        case completed
        case failed
        case cancel
        case scheduler
        case other(String)
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Describe.Data {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case importing
        case completed
        case failed
        case cancel
        case scheduler
        case other(String)
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Describe.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details: Hashable, Sendable, JSON.Coded {
        @Named("fileName")
        public var fileName: String?
        @Named("fileSize")
        public var fileSize: Int64?
        public var state: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Describe.Data.Details.State?
        public var progress: Int32?
        @Named("completeTime")
        public var completeTime: String?
        public var reason: String?
        @Named("totalRows")
        public var totalRows: Int64?

        public init(
            fileName: String? = nil,
            fileSize: Int64? = nil,
            state: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Describe.Data.Details.State? = nil,
            progress: Int32? = nil,
            completeTime: String? = nil,
            reason: String? = nil,
            totalRows: Int64? = nil
        ) {
            self.fileName = fileName
            self.fileSize = fileSize
            self.state = state
            self.progress = progress
            self.completeTime = completeTime
            self.reason = reason
            self.totalRows = totalRows
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Describe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("jobId")
        public var jobId: String?
        @Named("collectionName")
        public var collectionName: String?
        @Named("fileName")
        public var fileName: String?
        @Named("fileSize")
        public var fileSize: Int64?
        public var state: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Describe.Data.State?
        public var progress: Int32?
        @Named("completeTime")
        public var completeTime: String?
        public var reason: String?
        @Named("totalRows")
        public var totalRows: Int64?
        public var details: [ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Describe.Data.Details]?

        public init(
            jobId: String? = nil,
            collectionName: String? = nil,
            fileName: String? = nil,
            fileSize: Int64? = nil,
            state: ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Describe.Data.State? = nil,
            progress: Int32? = nil,
            completeTime: String? = nil,
            reason: String? = nil,
            totalRows: Int64? = nil,
            details: [ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Describe.Data.Details]? = nil
        ) {
            self.jobId = jobId
            self.collectionName = collectionName
            self.fileName = fileName
            self.fileSize = fileSize
            self.state = state
            self.progress = progress
            self.completeTime = completeTime
            self.reason = reason
            self.totalRows = totalRows
            self.details = details
        }
    }
}
