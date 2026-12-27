import Coder_Macros
public import JSON
public import JSON_Macros

extension Zilliz.Milvus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndexParams: Hashable, Sendable, JSON.Coded {
        @Named("fieldName")
        public var fieldName: String
        @Named("metricType")
        public var metricType: Zilliz.Milvus.IndexParams.MetricType?
        @Named("indexName")
        public var indexName: String?
        @Named("indexType")
        public var indexType: String?
        public var params: Zilliz.Milvus.IndexParams.Params?

        public init(fieldName: String, metricType: Zilliz.Milvus.IndexParams.MetricType? = nil, indexName: String? = nil, indexType: String? = nil, params: Zilliz.Milvus.IndexParams.Params? = nil) {
            self.fieldName = fieldName
            self.metricType = metricType
            self.indexName = indexName
            self.indexType = indexType
            self.params = params
        }
    }
}

extension Zilliz.Milvus.IndexParams.MetricType {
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

extension Zilliz.Milvus.IndexParams {
    public enum MetricType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case l2
        case ip
        case cosine
        case jaccard
        case hamming
        case other(String)
    }
}

extension Zilliz.Milvus.IndexParams {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Params: Hashable, Sendable, JSON.Coded {
        public var indexType: String
        @Named("M")
        public var m: Int64?
        @Named("efConstruction")
        public var efConstruction: Int64?
        public var nlist: Int64?

        public init(indexType: String, m: Int64? = nil, efConstruction: Int64? = nil, nlist: Int64? = nil) {
            self.indexType = indexType
            self.m = m
            self.efConstruction = efConstruction
            self.nlist = nlist
        }
    }
}
