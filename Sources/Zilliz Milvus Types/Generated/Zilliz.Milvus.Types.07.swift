import Coder_Macros
public import JSON
public import JSON_Macros

extension Zilliz.Milvus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionFieldIndexParams: Hashable, Sendable, JSON.Coded {
        @Named("fieldName")
        public var fieldName: String
        @Named("indexName")
        public var indexName: String?
        @Named("metricType")
        public var metricType: String?
        @Named("indexType")
        public var indexType: String?
        public var params: Zilliz.Milvus.FunctionFieldIndexParams.Params?

        public init(fieldName: String, indexName: String? = nil, metricType: String? = nil, indexType: String? = nil, params: Zilliz.Milvus.FunctionFieldIndexParams.Params? = nil) {
            self.fieldName = fieldName
            self.indexName = indexName
            self.metricType = metricType
            self.indexType = indexType
            self.params = params
        }
    }
}

extension Zilliz.Milvus.FunctionFieldIndexParams {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Params: Hashable, Sendable, JSON.Coded {
        public var indexType: String?
        @Rest
        public var additional: [String: JSON]

        public init(indexType: String? = nil, additional: [String: JSON] = [:]) {
            self.indexType = indexType
            self.additional = additional
        }
    }
}
