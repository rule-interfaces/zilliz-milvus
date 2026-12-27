import Coder_Macros
public import JSON
public import JSON_Macros

extension Zilliz.Milvus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionSchema: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: Zilliz.Milvus.FunctionSchema.TypeValue
        @Named("inputFieldNames")
        public var inputFieldNames: [String]
        @Named("outputFieldNames")
        public var outputFieldNames: [String]
        public var description: String?
        public var params: JSON?

        public init(name: String, type: Zilliz.Milvus.FunctionSchema.TypeValue, inputFieldNames: [String], outputFieldNames: [String], description: String? = nil, params: JSON? = nil) {
            self.name = name
            self.type = type
            self.inputFieldNames = inputFieldNames
            self.outputFieldNames = outputFieldNames
            self.description = description
            self.params = params
        }
    }
}

extension Zilliz.Milvus.FunctionSchema.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BM25": .bm25
            case "TEXTEMBEDDING": .textembedding
            case "RERANK": .rerank
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bm25: "BM25"
        case .textembedding: "TEXTEMBEDDING"
        case .rerank: "RERANK"
        case .other(let value): value
        }
    }
}

extension Zilliz.Milvus.FunctionSchema {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bm25
        case textembedding
        case rerank
        case other(String)
    }
}
