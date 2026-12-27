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
    public struct Fields: Fields.Interface, Sendable {
        public protocol Interface {
            func add(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Request.Add
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Reply.Add
            func alterProperties(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Request.AlterProperties
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Reply.AlterProperties
            func drop(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Request.Drop
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Reply.Drop
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields: HTTP.Interface {}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/collections/fields/add"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Request.Add.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Reply.Add.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Reply.Add.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.AlterProperties: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/collections/fields/alter_properties"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Request.AlterProperties.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Reply.AlterProperties.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Reply.AlterProperties.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Drop: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/collections/fields/drop"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Request.Drop.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Reply.Drop.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Reply.Drop.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields {
    public enum Request {}
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        public var schema: Zilliz.Milvus.FieldSchema
        @Named("dbName")
        public var dbName: String?

        public init(collectionName: String, schema: Zilliz.Milvus.FieldSchema, dbName: String? = nil) {
            self.collectionName = collectionName
            self.schema = schema
            self.dbName = dbName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlterProperties: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("fieldName")
        public var fieldName: String
        @Named("dbName")
        public var dbName: String?
        @Named("fieldParams")
        public var fieldParams: ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Request.AlterProperties.FieldParams?

        public init(
            collectionName: String,
            fieldName: String,
            dbName: String? = nil,
            fieldParams: ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Request.AlterProperties.FieldParams? = nil
        ) {
            self.collectionName = collectionName
            self.fieldName = fieldName
            self.dbName = dbName
            self.fieldParams = fieldParams
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Drop: Hashable, Sendable, JSON.Coded {
        @Named("collectionName")
        public var collectionName: String
        @Named("dbName")
        public var dbName: String?
        @Named("fieldName")
        public var fieldName: String?
        @Named("fieldId")
        public var fieldId: Int64?

        public init(collectionName: String, dbName: String? = nil, fieldName: String? = nil, fieldId: Int64? = nil) {
            self.collectionName = collectionName
            self.dbName = dbName
            self.fieldName = fieldName
            self.fieldId = fieldId
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields {
    public enum Reply {}
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Reply {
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

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlterProperties: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Drop: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Request.AlterProperties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldParams: Hashable, Sendable, JSON.Coded {
        public var maxLength: Int64?
        public var maxCapacity: Int64?
        public var mmapEnabled: Bool?

        public init(maxLength: Int64? = nil, maxCapacity: Int64? = nil, mmapEnabled: Bool? = nil) {
            self.maxLength = maxLength
            self.maxCapacity = maxCapacity
            self.mmapEnabled = mmapEnabled
        }
    }
}
