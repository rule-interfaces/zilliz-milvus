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
    public struct Common: Common.Interface, Sendable {
        public protocol Interface {
            func runAnalyzer(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Common.Request.RunAnalyzer
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Common.Reply.RunAnalyzer
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Common: HTTP.Interface {}

extension ZillizMilvusContracts.API.V2.Vectordb.Common.RunAnalyzer: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/common/run_analyzer"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Common.Request.RunAnalyzer.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Common.Reply.RunAnalyzer.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Common.Reply.RunAnalyzer.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Common {
    public enum Request {}
}

extension ZillizMilvusContracts.API.V2.Vectordb.Common.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunAnalyzer: Hashable, Sendable, JSON.Coded {
        public var text: [String]
        @Named("dbName")
        public var dbName: String?
        @Named("analyzerParams")
        public var analyzerParams: String?
        @Named("withDetail")
        public var withDetail: Bool?
        @Named("withHash")
        public var withHash: Bool?
        @Named("collectionName")
        public var collectionName: String?
        @Named("fieldName")
        public var fieldName: String?
        @Named("analyzerNames")
        public var analyzerNames: [String]?

        public init(
            text: [String],
            dbName: String? = nil,
            analyzerParams: String? = nil,
            withDetail: Bool? = nil,
            withHash: Bool? = nil,
            collectionName: String? = nil,
            fieldName: String? = nil,
            analyzerNames: [String]? = nil
        ) {
            self.text = text
            self.dbName = dbName
            self.analyzerParams = analyzerParams
            self.withDetail = withDetail
            self.withHash = withHash
            self.collectionName = collectionName
            self.fieldName = fieldName
            self.analyzerNames = analyzerNames
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Common {
    public enum Reply {}
}

extension ZillizMilvusContracts.API.V2.Vectordb.Common.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunAnalyzer: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: [ZillizMilvusContracts.API.V2.Vectordb.Common.Reply.RunAnalyzer.Data]?

        public init(code: Int64? = nil, data: [ZillizMilvusContracts.API.V2.Vectordb.Common.Reply.RunAnalyzer.Data]? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Common.Reply.RunAnalyzer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var tokens: [String]?

        public init(tokens: [String]? = nil) {
            self.tokens = tokens
        }
    }
}
