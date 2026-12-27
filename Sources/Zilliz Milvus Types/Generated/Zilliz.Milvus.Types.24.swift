import Coder_Macros
public import JSON
public import JSON_Macros

extension Zilliz.Milvus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndexDetails: Hashable, Sendable, JSON.Coded {
        @Named("indexName")
        public var indexName: String?
        @Named("fieldName")
        public var fieldName: String?
        @Named("metricType")
        public var metricType: String?

        public init(indexName: String? = nil, fieldName: String? = nil, metricType: String? = nil) {
            self.indexName = indexName
            self.fieldName = fieldName
            self.metricType = metricType
        }
    }
}
