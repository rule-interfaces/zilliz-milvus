import Coder_Macros
public import JSON
public import JSON_Macros

extension Zilliz.Milvus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StructArrayFieldSchema: Hashable, Sendable, JSON.Coded {
        @Named("fieldName")
        public var fieldName: String
        public var fields: [Zilliz.Milvus.FieldSchema]
        public var description: String?
        @Named("externalField")
        public var externalField: String?
        @Named("typeParams")
        public var typeParams: Zilliz.Milvus.StructArrayFieldSchema.TypeParams?
        public var nullable: Bool?

        public init(
            fieldName: String,
            fields: [Zilliz.Milvus.FieldSchema],
            description: String? = nil,
            externalField: String? = nil,
            typeParams: Zilliz.Milvus.StructArrayFieldSchema.TypeParams? = nil,
            nullable: Bool? = nil
        ) {
            self.fieldName = fieldName
            self.fields = fields
            self.description = description
            self.externalField = externalField
            self.typeParams = typeParams
            self.nullable = nullable
        }
    }
}

extension Zilliz.Milvus.StructArrayFieldSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeParams: Hashable, Sendable, JSON.Coded {
        public var maxCapacity: Int64

        public init(maxCapacity: Int64) {
            self.maxCapacity = maxCapacity
        }
    }
}
