import Coder_Macros
public import JSON
public import JSON_Macros

extension Zilliz.Milvus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricAggregationRequest: Hashable, Sendable, JSON.Coded {
        public var op: String
        @Named("fieldName")
        public var fieldName: String

        public init(op: String, fieldName: String) {
            self.op = op
            self.fieldName = fieldName
        }
    }
}
