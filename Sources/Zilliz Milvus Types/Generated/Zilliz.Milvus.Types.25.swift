public import JSON
public import JSON_Macros

extension Zilliz.Milvus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StructArrayFieldDetails: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var id: String?
        public var description: String?
        public var type: String?
        public var fields: [Zilliz.Milvus.StructArraySubFieldDetails]?
        public var params: [Zilliz.Milvus.StructArrayFieldDetails.Params]?

        public init(
            name: String? = nil,
            id: String? = nil,
            description: String? = nil,
            type: String? = nil,
            fields: [Zilliz.Milvus.StructArraySubFieldDetails]? = nil,
            params: [Zilliz.Milvus.StructArrayFieldDetails.Params]? = nil
        ) {
            self.name = name
            self.id = id
            self.description = description
            self.type = type
            self.fields = fields
            self.params = params
        }
    }
}

extension Zilliz.Milvus.StructArrayFieldDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Params: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var value: String?

        public init(key: String? = nil, value: String? = nil) {
            self.key = key
            self.value = value
        }
    }
}
