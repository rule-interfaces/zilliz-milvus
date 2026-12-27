import Coder_Macros
public import JSON
public import JSON_Macros

extension Zilliz.Milvus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationSortRequest: Hashable, Sendable, JSON.Coded {
        @Named("fieldName")
        public var fieldName: String
        public var direction: Zilliz.Milvus.AggregationSortRequest.Direction

        public init(fieldName: String, direction: Zilliz.Milvus.AggregationSortRequest.Direction) {
            self.fieldName = fieldName
            self.direction = direction
        }
    }
}

extension Zilliz.Milvus.AggregationSortRequest.Direction {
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

extension Zilliz.Milvus.AggregationSortRequest {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}
