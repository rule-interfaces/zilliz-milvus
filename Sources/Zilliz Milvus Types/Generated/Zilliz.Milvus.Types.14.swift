import Coder_Macros
public import JSON
public import JSON_Macros

extension Zilliz.Milvus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeCollectionSuccessResponse: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: Zilliz.Milvus.DescribeCollectionSuccessResponse.Data?

        public init(code: Int64? = nil, data: Zilliz.Milvus.DescribeCollectionSuccessResponse.Data? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension Zilliz.Milvus.DescribeCollectionSuccessResponse.Data.ConsistencyLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Strong": .strong
            case "Bounded": .bounded
            case "Session": .session
            case "Eventually": .eventually
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .strong: "Strong"
        case .bounded: "Bounded"
        case .session: "Session"
        case .eventually: "Eventually"
        case .other(let value): value
        }
    }
}

extension Zilliz.Milvus.DescribeCollectionSuccessResponse.Data {
    public enum ConsistencyLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strong
        case bounded
        case session
        case eventually
        case other(String)
    }
}

extension Zilliz.Milvus.DescribeCollectionSuccessResponse.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var value: String?

        public init(key: String? = nil, value: String? = nil) {
            self.key = key
            self.value = value
        }
    }
}

extension Zilliz.Milvus.DescribeCollectionSuccessResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var aliases: [String]?
        @Named("autoID")
        public var autoId: Bool?
        @Named("collectionID")
        public var collectionId: Int64?
        @Named("collectionName")
        public var collectionName: String?
        @Named("consistencyLevel")
        public var consistencyLevel: Zilliz.Milvus.DescribeCollectionSuccessResponse.Data.ConsistencyLevel?
        public var description: String?
        @Named("enableDynamicField")
        public var enableDynamicField: Bool?
        @Named("externalSource")
        public var externalSource: String?
        @Named("externalSpec")
        public var externalSpec: String?
        public var fields: [Zilliz.Milvus.FieldDetails]?
        public var functions: [Zilliz.Milvus.FunctionDetails]?
        public var indexes: [Zilliz.Milvus.IndexDetails]?
        public var load: String?
        @Named("partitionsNum")
        public var partitionsNum: Int64?
        public var properties: [Zilliz.Milvus.DescribeCollectionSuccessResponse.Data.Properties]?
        @Named("shardsNum")
        public var shardsNum: Int64?
        @Named("structFields")
        public var structFields: [Zilliz.Milvus.StructArrayFieldDetails]?

        public init(
            aliases: [String]? = nil,
            autoId: Bool? = nil,
            collectionId: Int64? = nil,
            collectionName: String? = nil,
            consistencyLevel: Zilliz.Milvus.DescribeCollectionSuccessResponse.Data.ConsistencyLevel? = nil,
            description: String? = nil,
            enableDynamicField: Bool? = nil,
            externalSource: String? = nil,
            externalSpec: String? = nil,
            fields: [Zilliz.Milvus.FieldDetails]? = nil,
            functions: [Zilliz.Milvus.FunctionDetails]? = nil,
            indexes: [Zilliz.Milvus.IndexDetails]? = nil,
            load: String? = nil,
            partitionsNum: Int64? = nil,
            properties: [Zilliz.Milvus.DescribeCollectionSuccessResponse.Data.Properties]? = nil,
            shardsNum: Int64? = nil,
            structFields: [Zilliz.Milvus.StructArrayFieldDetails]? = nil
        ) {
            self.aliases = aliases
            self.autoId = autoId
            self.collectionId = collectionId
            self.collectionName = collectionName
            self.consistencyLevel = consistencyLevel
            self.description = description
            self.enableDynamicField = enableDynamicField
            self.externalSource = externalSource
            self.externalSpec = externalSpec
            self.fields = fields
            self.functions = functions
            self.indexes = indexes
            self.load = load
            self.partitionsNum = partitionsNum
            self.properties = properties
            self.shardsNum = shardsNum
            self.structFields = structFields
        }
    }
}
