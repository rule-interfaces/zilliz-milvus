import Coder_Macros
public import JSON
public import JSON_Macros

extension Zilliz.Milvus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomSetupCollection: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("dbName")
        public var dbName: String?
        public var schema: Zilliz.Milvus.CustomCollectionSchema?
        @Named("indexParams")
        public var indexParams: [Zilliz.Milvus.IndexParams]?
        public var params: Zilliz.Milvus.CustomCollectionParams?
        public var description: String?
        @Named("consistencyLevel")
        public var consistencyLevel: Zilliz.Milvus.CustomSetupCollection.ConsistencyLevel?
        public var properties: JSON?
        @Named("externalSource")
        public var externalSource: String?
        @Named("externalSpec")
        public var externalSpec: String?

        public init(
            collectionName: String,
            dbName: String? = nil,
            schema: Zilliz.Milvus.CustomCollectionSchema? = nil,
            indexParams: [Zilliz.Milvus.IndexParams]? = nil,
            params: Zilliz.Milvus.CustomCollectionParams? = nil,
            description: String? = nil,
            consistencyLevel: Zilliz.Milvus.CustomSetupCollection.ConsistencyLevel? = nil,
            properties: JSON? = nil,
            externalSource: String? = nil,
            externalSpec: String? = nil
        ) {
            self.collectionName = collectionName
            self.dbName = dbName
            self.schema = schema
            self.indexParams = indexParams
            self.params = params
            self.description = description
            self.consistencyLevel = consistencyLevel
            self.properties = properties
            self.externalSource = externalSource
            self.externalSpec = externalSpec
        }
    }
}

extension Zilliz.Milvus.CustomSetupCollection.ConsistencyLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Strong": .strong
            case "Eventually": .eventually
            case "Session": .session
            case "Bounded": .bounded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .strong: "Strong"
        case .eventually: "Eventually"
        case .session: "Session"
        case .bounded: "Bounded"
        case .other(let value): value
        }
    }
}

extension Zilliz.Milvus.CustomSetupCollection {
    public enum ConsistencyLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strong
        case eventually
        case session
        case bounded
        case other(String)
    }
}
