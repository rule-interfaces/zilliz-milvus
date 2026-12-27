import Coder_Macros
public import JSON
public import JSON_Macros

extension Zilliz.Milvus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomCollectionSchema: Hashable, Sendable, JSON.Coded {
        @Named("autoID")
        public var autoId: Bool?
        @Named("enableDynamicField")
        public var enableDynamicField: Bool?
        public var fields: [Zilliz.Milvus.FieldSchema]?
        public var functions: [Zilliz.Milvus.FunctionSchema]?
        @Named("structFields")
        public var structFields: [Zilliz.Milvus.StructArrayFieldSchema]?
        @Named("externalSource")
        public var externalSource: String?
        @Named("externalSpec")
        public var externalSpec: String?

        public init(
            autoId: Bool? = nil,
            enableDynamicField: Bool? = nil,
            fields: [Zilliz.Milvus.FieldSchema]? = nil,
            functions: [Zilliz.Milvus.FunctionSchema]? = nil,
            structFields: [Zilliz.Milvus.StructArrayFieldSchema]? = nil,
            externalSource: String? = nil,
            externalSpec: String? = nil
        ) {
            self.autoId = autoId
            self.enableDynamicField = enableDynamicField
            self.fields = fields
            self.functions = functions
            self.structFields = structFields
            self.externalSource = externalSource
            self.externalSpec = externalSpec
        }
    }
}
