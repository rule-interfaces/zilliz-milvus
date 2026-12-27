import Coder_Macros
public import JSON
public import JSON_Macros

extension Zilliz.Milvus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeSchemaReq: Hashable, Sendable, JSON.Coded {
        @Named("leafType")
        public var leafType: String?
        @Named("arrayElement")
        public var arrayElement: Zilliz.Milvus.Indirect<Zilliz.Milvus.TypeSchemaReq>?
        @Named("typeParams")
        public var typeParams: JSON?
        public var nullable: Bool?

        public init(leafType: String? = nil, arrayElement: Zilliz.Milvus.Indirect<Zilliz.Milvus.TypeSchemaReq>? = nil, typeParams: JSON? = nil, nullable: Bool? = nil) {
            self.leafType = leafType
            self.arrayElement = arrayElement
            self.typeParams = typeParams
            self.nullable = nullable
        }
    }
}
