import Coder_Macros
public import JSON
public import JSON_Macros

extension Zilliz.Milvus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionDetails: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var type: String?
        public var id: String?
        @Named("inputFieldNames")
        public var inputFieldNames: [String]?
        @Named("outputFieldNames")
        public var outputFieldNames: [String]?
        public var params: JSON?

        public init(name: String? = nil, description: String? = nil, type: String? = nil, id: String? = nil, inputFieldNames: [String]? = nil, outputFieldNames: [String]? = nil, params: JSON? = nil) {
            self.name = name
            self.description = description
            self.type = type
            self.id = id
            self.inputFieldNames = inputFieldNames
            self.outputFieldNames = outputFieldNames
            self.params = params
        }
    }
}
