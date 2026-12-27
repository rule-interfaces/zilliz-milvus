public import JSON

extension Zilliz.Milvus.Failure {
    @frozen public struct Code: RawRepresentable, JSON.Coded, Hashable, Sendable {
        public let rawValue: Int

        public init(rawValue: Int) {
            self.rawValue = rawValue
        }
    }
}

extension Zilliz.Milvus.Failure.Code: ExpressibleByIntegerLiteral {
    public init(integerLiteral value: Int) {
        self.init(rawValue: value)
    }
}
