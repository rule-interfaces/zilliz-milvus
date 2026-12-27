import Coder_Macros
public import JSON
public import JSON_Macros

extension Zilliz.Milvus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchAggregationRequest: Hashable, Sendable, JSON.Coded {
        public var fields: [String]
        public var size: Int64
        @Named("searchSize")
        public var searchSize: Int64?
        public var metrics: [String: Zilliz.Milvus.MetricAggregationRequest]?
        public var order: [Zilliz.Milvus.AggregationOrderRequest]?
        @Named("topHits")
        public var topHits: Zilliz.Milvus.TopHitsRequest?
        @Named("subAggregation")
        public var subAggregation: Zilliz.Milvus.Indirect<Zilliz.Milvus.SearchAggregationRequest>?

        public init(
            fields: [String],
            size: Int64,
            searchSize: Int64? = nil,
            metrics: [String: Zilliz.Milvus.MetricAggregationRequest]? = nil,
            order: [Zilliz.Milvus.AggregationOrderRequest]? = nil,
            topHits: Zilliz.Milvus.TopHitsRequest? = nil,
            subAggregation: Zilliz.Milvus.Indirect<Zilliz.Milvus.SearchAggregationRequest>? = nil
        ) {
            self.fields = fields
            self.size = size
            self.searchSize = searchSize
            self.metrics = metrics
            self.order = order
            self.topHits = topHits
            self.subAggregation = subAggregation
        }
    }
}
