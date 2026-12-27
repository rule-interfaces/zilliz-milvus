import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Zilliz_Milvus_Types

extension ZillizMilvusContracts.API.V2.Vectordb.Collections {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct StructFields: StructFields.Interface, Sendable {
        public protocol Interface {
            func add(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Request.Add
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Reply.Add
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields: HTTP.Interface {}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/collections/struct_fields/add"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Request.Add.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Reply.Add.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Reply.Add.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields {
    public enum Request {}
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        public var schema: ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Request.Add.Schema
        @Named("dbName")
        public var dbName: String?

        public init(collectionName: String, schema: ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Request.Add.Schema, dbName: String? = nil) {
            self.collectionName = collectionName
            self.schema = schema
            self.dbName = dbName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields {
    public enum Reply {}
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Request.Add.Schema.DataType {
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

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Request.Add.Schema.ElementDataType {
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

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Request.Add.Schema {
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

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Request.Add.Schema {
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

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Request.Add.Schema {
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

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Request.Add {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Schema: Hashable, Sendable, JSON.Coded {
        @Named("fieldName")
        public var fieldName: String
        @Named("dataType")
        public var dataType: ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Request.Add.Schema.DataType
        public var description: String?
        @Named("elementDataType")
        public var elementDataType: ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Request.Add.Schema.ElementDataType?
        public var nullable: Bool?
        @Named("typeParams")
        public var typeParams: JSON?
        @Named("externalField")
        public var externalField: String?
        @Named("isPrimary")
        public var isPrimary: Bool?
        @Named("isPartitionKey")
        public var isPartitionKey: Bool?
        @Named("isClusteringKey")
        public var isClusteringKey: Bool?
        @Named("elementTypeParams")
        public var elementTypeParams: ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Request.Add.Schema.ElementTypeParams?
        public var fields: [Zilliz.Milvus.FieldSchema]?
        @Named("defaultValue")
        public var defaultValue: String?
        @Named("elementNullable")
        public var elementNullable: Bool?
        @Named("typeSchema")
        public var typeSchema: Zilliz.Milvus.TypeSchemaReq?

        public init(
            fieldName: String,
            dataType: ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Request.Add.Schema.DataType,
            description: String? = nil,
            elementDataType: ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Request.Add.Schema.ElementDataType? = nil,
            nullable: Bool? = nil,
            typeParams: JSON? = nil,
            externalField: String? = nil,
            isPrimary: Bool? = nil,
            isPartitionKey: Bool? = nil,
            isClusteringKey: Bool? = nil,
            elementTypeParams: ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Request.Add.Schema.ElementTypeParams? = nil,
            fields: [Zilliz.Milvus.FieldSchema]? = nil,
            defaultValue: String? = nil,
            elementNullable: Bool? = nil,
            typeSchema: Zilliz.Milvus.TypeSchemaReq? = nil
        ) {
            self.fieldName = fieldName
            self.dataType = dataType
            self.description = description
            self.elementDataType = elementDataType
            self.nullable = nullable
            self.typeParams = typeParams
            self.externalField = externalField
            self.isPrimary = isPrimary
            self.isPartitionKey = isPartitionKey
            self.isClusteringKey = isClusteringKey
            self.elementTypeParams = elementTypeParams
            self.fields = fields
            self.defaultValue = defaultValue
            self.elementNullable = elementNullable
            self.typeSchema = typeSchema
        }
    }
}
