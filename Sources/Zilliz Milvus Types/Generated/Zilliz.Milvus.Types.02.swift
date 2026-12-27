import Coder_Macros
public import JSON
public import JSON_Macros

extension Zilliz.Milvus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldSchema: Hashable, Sendable, JSON.Coded {
        @Named("fieldName")
        public var fieldName: String
        @Named("dataType")
        public var dataType: Zilliz.Milvus.FieldSchema.DataType
        @Named("elementDataType")
        public var elementDataType: Zilliz.Milvus.FieldSchema.ElementDataType?
        @Named("externalField")
        public var externalField: String?
        @Named("isPrimary")
        public var isPrimary: Bool?
        @Named("isPartitionKey")
        public var isPartitionKey: Bool?
        @Named("isClusteringKey")
        public var isClusteringKey: Bool?
        @Named("elementTypeParams")
        public var elementTypeParams: Zilliz.Milvus.FieldSchema.ElementTypeParams?
        public var description: String?
        @Named("typeParams")
        public var typeParams: JSON?
        public var fields: [Zilliz.Milvus.FieldSchema]?
        public var nullable: Bool?
        @Named("defaultValue")
        public var defaultValue: String?
        @Named("elementNullable")
        public var elementNullable: Bool?
        @Named("typeSchema")
        public var typeSchema: Zilliz.Milvus.TypeSchemaReq?

        public init(
            fieldName: String,
            dataType: Zilliz.Milvus.FieldSchema.DataType,
            elementDataType: Zilliz.Milvus.FieldSchema.ElementDataType? = nil,
            externalField: String? = nil,
            isPrimary: Bool? = nil,
            isPartitionKey: Bool? = nil,
            isClusteringKey: Bool? = nil,
            elementTypeParams: Zilliz.Milvus.FieldSchema.ElementTypeParams? = nil,
            description: String? = nil,
            typeParams: JSON? = nil,
            fields: [Zilliz.Milvus.FieldSchema]? = nil,
            nullable: Bool? = nil,
            defaultValue: String? = nil,
            elementNullable: Bool? = nil,
            typeSchema: Zilliz.Milvus.TypeSchemaReq? = nil
        ) {
            self.fieldName = fieldName
            self.dataType = dataType
            self.elementDataType = elementDataType
            self.externalField = externalField
            self.isPrimary = isPrimary
            self.isPartitionKey = isPartitionKey
            self.isClusteringKey = isClusteringKey
            self.elementTypeParams = elementTypeParams
            self.description = description
            self.typeParams = typeParams
            self.fields = fields
            self.nullable = nullable
            self.defaultValue = defaultValue
            self.elementNullable = elementNullable
            self.typeSchema = typeSchema
        }
    }
}

extension Zilliz.Milvus.FieldSchema.DataType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Bool": .bool
            case "Int8": .int8
            case "Int16": .int16
            case "Int32": .int32
            case "Int64": .int64
            case "Float": .float
            case "Double": .double
            case "VarChar": .varChar
            case "Array": .array
            case "Json": .json
            case "Geometry": .geometry
            case "BinaryVector": .binaryVector
            case "FloatVector": .floatVector
            case "Float16Vector": .float16Vector
            case "BFloat16Vector": .bFloat16Vector
            case "SparseFloatVector": .sparseFloatVector
            case "Int8Vector": .int8Vector
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bool: "Bool"
        case .int8: "Int8"
        case .int16: "Int16"
        case .int32: "Int32"
        case .int64: "Int64"
        case .float: "Float"
        case .double: "Double"
        case .varChar: "VarChar"
        case .array: "Array"
        case .json: "Json"
        case .geometry: "Geometry"
        case .binaryVector: "BinaryVector"
        case .floatVector: "FloatVector"
        case .float16Vector: "Float16Vector"
        case .bFloat16Vector: "BFloat16Vector"
        case .sparseFloatVector: "SparseFloatVector"
        case .int8Vector: "Int8Vector"
        case .other(let value): value
        }
    }
}

extension Zilliz.Milvus.FieldSchema.ElementDataType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Bool": .bool
            case "Int8": .int8
            case "Int16": .int16
            case "Int32": .int32
            case "Int64": .int64
            case "Float": .float
            case "Double": .double
            case "VarChar": .varChar
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bool: "Bool"
        case .int8: "Int8"
        case .int16: "Int16"
        case .int32: "Int32"
        case .int64: "Int64"
        case .float: "Float"
        case .double: "Double"
        case .varChar: "VarChar"
        case .other(let value): value
        }
    }
}

extension Zilliz.Milvus.FieldSchema {
    public enum DataType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bool
        case int8
        case int16
        case int32
        case int64
        case float
        case double
        case varChar
        case array
        case json
        case geometry
        case binaryVector
        case floatVector
        case float16Vector
        case bFloat16Vector
        case sparseFloatVector
        case int8Vector
        case other(String)
    }
}

extension Zilliz.Milvus.FieldSchema {
    public enum ElementDataType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bool
        case int8
        case int16
        case int32
        case int64
        case float
        case double
        case varChar
        case other(String)
    }
}

extension Zilliz.Milvus.FieldSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ElementTypeParams: Hashable, Sendable, JSON.Coded {
        public var maxLength: Int64?
        public var dim: Int64?
        public var maxCapacity: Int64?

        public init(maxLength: Int64? = nil, dim: Int64? = nil, maxCapacity: Int64? = nil) {
            self.maxLength = maxLength
            self.dim = dim
            self.maxCapacity = maxCapacity
        }
    }
}
