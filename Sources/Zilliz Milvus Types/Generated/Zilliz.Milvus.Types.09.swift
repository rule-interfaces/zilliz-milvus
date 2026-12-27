public import JSON
public import JSON_Macros

extension Zilliz.Milvus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationOrderRequest: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var direction: Zilliz.Milvus.AggregationOrderRequest.Direction

        public init(key: String, direction: Zilliz.Milvus.AggregationOrderRequest.Direction) {
            self.key = key
            self.direction = direction
        }
    }
}

extension Zilliz.Milvus.AggregationOrderRequest.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension Zilliz.Milvus.AggregationOrderRequest {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}
