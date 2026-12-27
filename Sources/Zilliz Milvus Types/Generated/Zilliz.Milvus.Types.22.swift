import Coder_Macros
public import JSON
public import JSON_Macros

extension Zilliz.Milvus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldDetails: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("primaryKey")
        public var primaryKey: Bool?
        @Named("partitionKey")
        public var partitionKey: Bool?
        @Named("clusteringKey")
        public var clusteringKey: Bool?
        @Named("autoId")
        public var autoId: Bool?
        public var description: String?
        public var nullable: Bool?
        @Named("defaultValue")
        public var defaultValue: String?
        @Named("isFunctionOutput")
        public var isFunctionOutput: Bool?
        public var type: String?
        public var id: String?
        public var params: JSON?
        @Named("elementType")
        public var elementType: String?

        public init(
            name: String? = nil,
            primaryKey: Bool? = nil,
            partitionKey: Bool? = nil,
            clusteringKey: Bool? = nil,
            autoId: Bool? = nil,
            description: String? = nil,
            nullable: Bool? = nil,
            defaultValue: String? = nil,
            isFunctionOutput: Bool? = nil,
            type: String? = nil,
            id: String? = nil,
            params: JSON? = nil,
            elementType: String? = nil
        ) {
            self.name = name
            self.primaryKey = primaryKey
            self.partitionKey = partitionKey
            self.clusteringKey = clusteringKey
            self.autoId = autoId
            self.description = description
            self.nullable = nullable
            self.defaultValue = defaultValue
            self.isFunctionOutput = isFunctionOutput
            self.type = type
            self.id = id
            self.params = params
            self.elementType = elementType
        }
    }
}
