public import JSON
public import JSON_Macros

extension Zilliz.Milvus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopHitsRequest: Hashable, Sendable, JSON.Coded {
        public var size: Int64
        public var sort: [Zilliz.Milvus.AggregationSortRequest]?

        public init(size: Int64, sort: [Zilliz.Milvus.AggregationSortRequest]? = nil) {
            self.size = size
            self.sort = sort
        }
    }
}
