public import JSON
public import JSON_Macros

extension Zilliz.Milvus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StructArraySubFieldDetails: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var id: String?
        public var type: Zilliz.Milvus.StructArraySubFieldDetails.TypeValue?
        public var params: [Zilliz.Milvus.StructArraySubFieldDetails.Params]?

        public init(name: String? = nil, id: String? = nil, type: Zilliz.Milvus.StructArraySubFieldDetails.TypeValue? = nil, params: [Zilliz.Milvus.StructArraySubFieldDetails.Params]? = nil) {
            self.name = name
            self.id = id
            self.type = type
            self.params = params
        }
    }
}

extension Zilliz.Milvus.StructArraySubFieldDetails.TypeValue {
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
            case "BinaryVector": .binaryVector
            case "FloatVector": .floatVector
            case "Float16Vector": .float16Vector
            case "BFloat16Vector": .bFloat16Vector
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
        case .binaryVector: "BinaryVector"
        case .floatVector: "FloatVector"
        case .float16Vector: "Float16Vector"
        case .bFloat16Vector: "BFloat16Vector"
        case .int8Vector: "Int8Vector"
        case .other(let value): value
        }
    }
}

extension Zilliz.Milvus.StructArraySubFieldDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bool
        case int8
        case int16
        case int32
        case int64
        case float
        case double
        case varChar
        case binaryVector
        case floatVector
        case float16Vector
        case bFloat16Vector
        case int8Vector
        case other(String)
    }
}

extension Zilliz.Milvus.StructArraySubFieldDetails {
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
