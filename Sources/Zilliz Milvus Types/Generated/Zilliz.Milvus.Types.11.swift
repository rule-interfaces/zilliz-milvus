import Coder_Macros
public import JSON
public import JSON_Macros

extension Zilliz.Milvus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuickSetupCollection: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("dbName")
        public var dbName: String?
        public var dimension: Int64?
        @Named("metricType")
        public var metricType: Zilliz.Milvus.QuickSetupCollection.MetricType?
        @Named("idType")
        public var idType: Zilliz.Milvus.QuickSetupCollection.IdType?
        @Named("autoID")
        public var autoId: Bool?
        @Named("primaryFieldName")
        public var primaryFieldName: String?
        @Named("vectorFieldName")
        public var vectorFieldName: String?
        public var description: String?
        public var params: Zilliz.Milvus.QuickCollectionParams?
        @Named("consistencyLevel")
        public var consistencyLevel: Zilliz.Milvus.QuickSetupCollection.ConsistencyLevel?
        public var properties: JSON?
        @Named("vectorFieldType")
        public var vectorFieldType: String?

        public init(
            collectionName: String,
            dbName: String? = nil,
            dimension: Int64? = nil,
            metricType: Zilliz.Milvus.QuickSetupCollection.MetricType? = nil,
            idType: Zilliz.Milvus.QuickSetupCollection.IdType? = nil,
            autoId: Bool? = nil,
            primaryFieldName: String? = nil,
            vectorFieldName: String? = nil,
            description: String? = nil,
            params: Zilliz.Milvus.QuickCollectionParams? = nil,
            consistencyLevel: Zilliz.Milvus.QuickSetupCollection.ConsistencyLevel? = nil,
            properties: JSON? = nil,
            vectorFieldType: String? = nil
        ) {
            self.collectionName = collectionName
            self.dbName = dbName
            self.dimension = dimension
            self.metricType = metricType
            self.idType = idType
            self.autoId = autoId
            self.primaryFieldName = primaryFieldName
            self.vectorFieldName = vectorFieldName
            self.description = description
            self.params = params
            self.consistencyLevel = consistencyLevel
            self.properties = properties
            self.vectorFieldType = vectorFieldType
        }
    }
}

extension Zilliz.Milvus.QuickSetupCollection.MetricType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "L2": .l2
            case "IP": .ip
            case "COSINE": .cosine
            case "JACCARD": .jaccard
            case "HAMMING": .hamming
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .l2: "L2"
        case .ip: "IP"
        case .cosine: "COSINE"
        case .jaccard: "JACCARD"
        case .hamming: "HAMMING"
        case .other(let value): value
        }
    }
}

extension Zilliz.Milvus.QuickSetupCollection.IdType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VarChar": .varChar
            case "Int64": .int64
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .varChar: "VarChar"
        case .int64: "Int64"
        case .other(let value): value
        }
    }
}

extension Zilliz.Milvus.QuickSetupCollection.ConsistencyLevel {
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

extension Zilliz.Milvus.QuickSetupCollection {
    public enum MetricType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case l2
        case ip
        case cosine
        case jaccard
        case hamming
        case other(String)
    }
}

extension Zilliz.Milvus.QuickSetupCollection {
    public enum IdType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case varChar
        case int64
        case other(String)
    }
}

extension Zilliz.Milvus.QuickSetupCollection {
    public enum ConsistencyLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strong
        case eventually
        case session
        case bounded
        case other(String)
    }
}
