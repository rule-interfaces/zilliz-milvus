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

extension ZillizMilvusContracts.API.V2.Vectordb {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Databases: Databases.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.Create) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.Create
            func list(_ request: ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.List) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.List
            func describe(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.Describe
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.Describe
            func alter(_ request: ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.Alter) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.Alter
            func dropProperties(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.DropProperties
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.DropProperties
            func drop(_ request: ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.Drop) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.Drop
            func alterProperties(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.AlterProperties
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.AlterProperties
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Databases: HTTP.Interface {}

extension ZillizMilvusContracts.API.V2.Vectordb.Databases.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/databases/create"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.Create.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.Create.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Databases.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/databases/list"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.List.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.List.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.List.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Databases.Describe: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/databases/describe"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.Describe.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.Describe.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.Describe.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Databases.Alter: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/databases/alter"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.Alter.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.Alter.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.Alter.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Databases.DropProperties: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/databases/drop_properties"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.DropProperties.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.DropProperties.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.DropProperties.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Databases.Drop: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/databases/drop"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.Drop.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.Drop.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.Drop.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Databases.AlterProperties: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/databases/alter_properties"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.AlterProperties.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.AlterProperties.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.AlterProperties.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Databases {
    public enum Request {}
}

extension ZillizMilvusContracts.API.V2.Vectordb.Databases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("dbName")
        public var dbName: String
        public var properties: ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.Create.Properties?

        public init(dbName: String, properties: ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.Create.Properties? = nil) {
            self.dbName = dbName
            self.properties = properties
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Databases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {

        public init() {
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Databases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Describe: Hashable, Sendable, JSON.Coded {
        @Named("dbName")
        public var dbName: String

        public init(dbName: String) {
            self.dbName = dbName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Databases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Alter: Hashable, Sendable, JSON.Coded {
        @Named("dbName")
        public var dbName: String
        public var properties: ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.Alter.Properties?

        public init(dbName: String, properties: ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.Alter.Properties? = nil) {
            self.dbName = dbName
            self.properties = properties
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Databases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DropProperties: Hashable, Sendable, JSON.Coded {
        @Named("dbName")
        public var dbName: String
        @Named("propertyKeys")
        public var propertyKeys: [ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.DropProperties.PropertyKeys]?

        public init(dbName: String, propertyKeys: [ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.DropProperties.PropertyKeys]? = nil) {
            self.dbName = dbName
            self.propertyKeys = propertyKeys
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Databases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Drop: Hashable, Sendable, JSON.Coded {
        @Named("dbName")
        public var dbName: String

        public init(dbName: String) {
            self.dbName = dbName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Databases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlterProperties: Hashable, Sendable, JSON.Coded {
        @Named("dbName")
        public var dbName: String
        public var properties: JSON?

        public init(dbName: String, properties: JSON? = nil) {
            self.dbName = dbName
            self.properties = properties
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Databases {
    public enum Reply {}
}

extension ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: [String]?

        public init(code: Int64? = nil, data: [String]? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Describe: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.Describe.Data?

        public init(code: Int64? = nil, data: ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.Describe.Data? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Alter: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DropProperties: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply {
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

extension ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply {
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

extension ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        @Named("database.replica.number")
        public var databaseReplicaNumber: Int64?
        @Named("database.resource_groups")
        public var databaseResourceGroups: String?
        @Named("database.diskQuota.mb")
        public var databaseDiskQuotaMb: Int64?
        @Named("database.max.collections")
        public var databaseMaxCollections: Int64?
        @Named("database.force.deny.writing")
        public var databaseForceDenyWriting: Bool?
        @Named("database.force.deny.reading")
        public var databaseForceDenyReading: Bool?
        @Named("database.force.deny.ddl")
        public var databaseForceDenyDdl: Bool?
        @Named("database.force.deny.collectionDDL")
        public var databaseForceDenyCollectionDdl: Bool?
        @Named("database.force.deny.partitionDDL")
        public var databaseForceDenyPartitionDdl: Bool?
        @Named("database.force.deny.index")
        public var databaseForceDenyIndex: Bool?
        @Named("database.force.deny.flush")
        public var databaseForceDenyFlush: Bool?
        @Named("database.force.deny.compaction")
        public var databaseForceDenyCompaction: Bool?
        public var timezone: String?
        @Named("cipher.enabled")
        public var cipherEnabled: String?
        @Named("cipher.key")
        public var cipherKey: String?

        public init(
            databaseReplicaNumber: Int64? = nil,
            databaseResourceGroups: String? = nil,
            databaseDiskQuotaMb: Int64? = nil,
            databaseMaxCollections: Int64? = nil,
            databaseForceDenyWriting: Bool? = nil,
            databaseForceDenyReading: Bool? = nil,
            databaseForceDenyDdl: Bool? = nil,
            databaseForceDenyCollectionDdl: Bool? = nil,
            databaseForceDenyPartitionDdl: Bool? = nil,
            databaseForceDenyIndex: Bool? = nil,
            databaseForceDenyFlush: Bool? = nil,
            databaseForceDenyCompaction: Bool? = nil,
            timezone: String? = nil,
            cipherEnabled: String? = nil,
            cipherKey: String? = nil
        ) {
            self.databaseReplicaNumber = databaseReplicaNumber
            self.databaseResourceGroups = databaseResourceGroups
            self.databaseDiskQuotaMb = databaseDiskQuotaMb
            self.databaseMaxCollections = databaseMaxCollections
            self.databaseForceDenyWriting = databaseForceDenyWriting
            self.databaseForceDenyReading = databaseForceDenyReading
            self.databaseForceDenyDdl = databaseForceDenyDdl
            self.databaseForceDenyCollectionDdl = databaseForceDenyCollectionDdl
            self.databaseForceDenyPartitionDdl = databaseForceDenyPartitionDdl
            self.databaseForceDenyIndex = databaseForceDenyIndex
            self.databaseForceDenyFlush = databaseForceDenyFlush
            self.databaseForceDenyCompaction = databaseForceDenyCompaction
            self.timezone = timezone
            self.cipherEnabled = cipherEnabled
            self.cipherKey = cipherKey
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.Describe.Data.Properties.Key {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "database.replica.number": .databaseReplicaNumber
            case "database.resource_groups": .databaseResourceGroups
            case "database.diskQuota.mb": .databaseDiskQuotaMb
            case "database.max.collections": .databaseMaxCollections
            case "database.force.deny.writing": .databaseForceDenyWriting
            case "database.force.deny.reading": .databaseForceDenyReading
            case "database.force.deny.ddl": .databaseForceDenyDdl
            case "database.force.deny.collectionDDL": .databaseForceDenyCollectionDdl
            case "database.force.deny.partitionDDL": .databaseForceDenyPartitionDdl
            case "database.force.deny.index": .databaseForceDenyIndex
            case "database.force.deny.flush": .databaseForceDenyFlush
            case "database.force.deny.compaction": .databaseForceDenyCompaction
            case "timezone": .timezone
            case "cipher.enabled": .cipherEnabled
            case "cipher.key": .cipherKey
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .databaseReplicaNumber: "database.replica.number"
        case .databaseResourceGroups: "database.resource_groups"
        case .databaseDiskQuotaMb: "database.diskQuota.mb"
        case .databaseMaxCollections: "database.max.collections"
        case .databaseForceDenyWriting: "database.force.deny.writing"
        case .databaseForceDenyReading: "database.force.deny.reading"
        case .databaseForceDenyDdl: "database.force.deny.ddl"
        case .databaseForceDenyCollectionDdl: "database.force.deny.collectionDDL"
        case .databaseForceDenyPartitionDdl: "database.force.deny.partitionDDL"
        case .databaseForceDenyIndex: "database.force.deny.index"
        case .databaseForceDenyFlush: "database.force.deny.flush"
        case .databaseForceDenyCompaction: "database.force.deny.compaction"
        case .timezone: "timezone"
        case .cipherEnabled: "cipher.enabled"
        case .cipherKey: "cipher.key"
        case .other(let value): value
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.Describe.Data.Properties {
    public enum Key: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case databaseReplicaNumber
        case databaseResourceGroups
        case databaseDiskQuotaMb
        case databaseMaxCollections
        case databaseForceDenyWriting
        case databaseForceDenyReading
        case databaseForceDenyDdl
        case databaseForceDenyCollectionDdl
        case databaseForceDenyPartitionDdl
        case databaseForceDenyIndex
        case databaseForceDenyFlush
        case databaseForceDenyCompaction
        case timezone
        case cipherEnabled
        case cipherKey
        case other(String)
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.Describe.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var key: ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.Describe.Data.Properties.Key?
        public var value: String?

        public init(key: ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.Describe.Data.Properties.Key? = nil, value: String? = nil) {
            self.key = key
            self.value = value
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.Describe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("dbName")
        public var dbName: String?
        @Named("dbID")
        public var dbId: Int64?
        public var properties: [ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.Describe.Data.Properties]?

        public init(dbName: String? = nil, dbId: Int64? = nil, properties: [ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.Describe.Data.Properties]? = nil) {
            self.dbName = dbName
            self.dbId = dbId
            self.properties = properties
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.Alter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        @Named("database.replica.number")
        public var databaseReplicaNumber: Int64?
        @Named("database.resource_groups")
        public var databaseResourceGroups: String?
        @Named("database.diskQuota.mb")
        public var databaseDiskQuotaMb: Int64?
        @Named("database.max.collections")
        public var databaseMaxCollections: Int64?
        @Named("database.force.deny.writing")
        public var databaseForceDenyWriting: Bool?
        @Named("database.force.deny.reading")
        public var databaseForceDenyReading: Bool?
        @Named("database.force.deny.ddl")
        public var databaseForceDenyDdl: Bool?
        @Named("database.force.deny.collectionDDL")
        public var databaseForceDenyCollectionDdl: Bool?
        @Named("database.force.deny.partitionDDL")
        public var databaseForceDenyPartitionDdl: Bool?
        @Named("database.force.deny.index")
        public var databaseForceDenyIndex: Bool?
        @Named("database.force.deny.flush")
        public var databaseForceDenyFlush: Bool?
        @Named("database.force.deny.compaction")
        public var databaseForceDenyCompaction: Bool?
        public var timezone: String?
        @Named("cipher.enabled")
        public var cipherEnabled: String?
        @Named("cipher.key")
        public var cipherKey: String?

        public init(
            databaseReplicaNumber: Int64? = nil,
            databaseResourceGroups: String? = nil,
            databaseDiskQuotaMb: Int64? = nil,
            databaseMaxCollections: Int64? = nil,
            databaseForceDenyWriting: Bool? = nil,
            databaseForceDenyReading: Bool? = nil,
            databaseForceDenyDdl: Bool? = nil,
            databaseForceDenyCollectionDdl: Bool? = nil,
            databaseForceDenyPartitionDdl: Bool? = nil,
            databaseForceDenyIndex: Bool? = nil,
            databaseForceDenyFlush: Bool? = nil,
            databaseForceDenyCompaction: Bool? = nil,
            timezone: String? = nil,
            cipherEnabled: String? = nil,
            cipherKey: String? = nil
        ) {
            self.databaseReplicaNumber = databaseReplicaNumber
            self.databaseResourceGroups = databaseResourceGroups
            self.databaseDiskQuotaMb = databaseDiskQuotaMb
            self.databaseMaxCollections = databaseMaxCollections
            self.databaseForceDenyWriting = databaseForceDenyWriting
            self.databaseForceDenyReading = databaseForceDenyReading
            self.databaseForceDenyDdl = databaseForceDenyDdl
            self.databaseForceDenyCollectionDdl = databaseForceDenyCollectionDdl
            self.databaseForceDenyPartitionDdl = databaseForceDenyPartitionDdl
            self.databaseForceDenyIndex = databaseForceDenyIndex
            self.databaseForceDenyFlush = databaseForceDenyFlush
            self.databaseForceDenyCompaction = databaseForceDenyCompaction
            self.timezone = timezone
            self.cipherEnabled = cipherEnabled
            self.cipherKey = cipherKey
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.DropProperties.PropertyKeys {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "database.replica.number": .databaseReplicaNumber
            case "database.resource_groups": .databaseResourceGroups
            case "database.diskQuota.mb": .databaseDiskQuotaMb
            case "database.max.collections": .databaseMaxCollections
            case "database.force.deny.writing": .databaseForceDenyWriting
            case "database.force.deny.reading": .databaseForceDenyReading
            case "database.force.deny.ddl": .databaseForceDenyDdl
            case "database.force.deny.collectionDDL": .databaseForceDenyCollectionDdl
            case "database.force.deny.partitionDDL": .databaseForceDenyPartitionDdl
            case "database.force.deny.index": .databaseForceDenyIndex
            case "database.force.deny.flush": .databaseForceDenyFlush
            case "database.force.deny.compaction": .databaseForceDenyCompaction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .databaseReplicaNumber: "database.replica.number"
        case .databaseResourceGroups: "database.resource_groups"
        case .databaseDiskQuotaMb: "database.diskQuota.mb"
        case .databaseMaxCollections: "database.max.collections"
        case .databaseForceDenyWriting: "database.force.deny.writing"
        case .databaseForceDenyReading: "database.force.deny.reading"
        case .databaseForceDenyDdl: "database.force.deny.ddl"
        case .databaseForceDenyCollectionDdl: "database.force.deny.collectionDDL"
        case .databaseForceDenyPartitionDdl: "database.force.deny.partitionDDL"
        case .databaseForceDenyIndex: "database.force.deny.index"
        case .databaseForceDenyFlush: "database.force.deny.flush"
        case .databaseForceDenyCompaction: "database.force.deny.compaction"
        case .other(let value): value
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.DropProperties {
    public enum PropertyKeys: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case databaseReplicaNumber
        case databaseResourceGroups
        case databaseDiskQuotaMb
        case databaseMaxCollections
        case databaseForceDenyWriting
        case databaseForceDenyReading
        case databaseForceDenyDdl
        case databaseForceDenyCollectionDdl
        case databaseForceDenyPartitionDdl
        case databaseForceDenyIndex
        case databaseForceDenyFlush
        case databaseForceDenyCompaction
        case other(String)
    }
}
