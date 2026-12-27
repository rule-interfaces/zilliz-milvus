import Coder_Macros
public import JSON
public import JSON_Macros

extension Zilliz.Milvus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectionSchema: Hashable, Sendable, JSON.Coded {
        @Named("autoID")
        public var autoId: Bool?
        @Named("enableDynamicField")
        public var enableDynamicField: Bool?
        public var fields: [Zilliz.Milvus.FieldSchema]?
        public var functions: [Zilliz.Milvus.FunctionSchema]?
        @Named("externalSource")
        public var externalSource: String?
        @Named("externalSpec")
        public var externalSpec: String?
        @Named("structFields")
        public var structFields: [Zilliz.Milvus.StructArrayFieldSchema]?

        public init(
            autoId: Bool? = nil,
            enableDynamicField: Bool? = nil,
            fields: [Zilliz.Milvus.FieldSchema]? = nil,
            functions: [Zilliz.Milvus.FunctionSchema]? = nil,
            externalSource: String? = nil,
            externalSpec: String? = nil,
            structFields: [Zilliz.Milvus.StructArrayFieldSchema]? = nil
        ) {
            self.autoId = autoId
            self.enableDynamicField = enableDynamicField
            self.fields = fields
            self.functions = functions
            self.externalSource = externalSource
            self.externalSpec = externalSpec
            self.structFields = structFields
        }
    }
}
