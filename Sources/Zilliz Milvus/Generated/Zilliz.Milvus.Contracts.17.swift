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
    public struct ResourceGroups: ResourceGroups.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Create
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Create
            func alter(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Alter
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Alter
            func describe(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Describe
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Describe
            func list(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.List
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.List
            func drop(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Drop
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Drop
            func transferReplica(
                _ request: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.TransferReplica
            ) async throws(Zilliz.Milvus.Failure) -> ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.TransferReplica
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups: HTTP.Interface {}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/resource_groups/create"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Create.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Create.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Alter: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/resource_groups/alter"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Alter.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Alter.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Alter.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Describe: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/resource_groups/describe"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Describe.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Describe.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Describe.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/resource_groups/list"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.List.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.List.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.List.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Drop: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/resource_groups/drop"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Drop.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Drop.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Drop.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.TransferReplica: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vectordb/resource_groups/transfer_replica"
        HTTP.Body.json(ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.TransferReplica.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.TransferReplica.Codec>, Zilliz.Milvus.Failure.Refusal> {
        .init(HTTP.Reply.JSON(ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.TransferReplica.coder), or: Zilliz.Milvus.Failure.Refusal(withinSuccess: true))
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups {
    public enum Request {}
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var config: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Create.Config?

        public init(name: String, config: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Create.Config? = nil) {
            self.name = name
            self.config = config
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Alter: Hashable, Sendable, JSON.Coded {
        public var resourceGroups: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Alter.ResourceGroups

        public init(resourceGroups: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Alter.ResourceGroups) {
            self.resourceGroups = resourceGroups
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Describe: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var config: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Describe.Config?

        public init(name: String, config: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Describe.Config? = nil) {
            self.name = name
            self.config = config
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {

        public init() {
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Drop: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var config: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Drop.Config?

        public init(name: String, config: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Drop.Config? = nil) {
            self.name = name
            self.config = config
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferReplica: Hashable, Sendable, JSON.Coded {
        @Named("sourceRgName")
        public var sourceRgName: String
        @Named("targetRgName")
        public var targetRgName: String
        @Named("collectionName")
        public var collectionName: String
        @Named("replicaNum")
        public var replicaNum: Int64

        public init(sourceRgName: String, targetRgName: String, collectionName: String, replicaNum: Int64) {
            self.sourceRgName = sourceRgName
            self.targetRgName = targetRgName
            self.collectionName = collectionName
            self.replicaNum = replicaNum
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups {
    public enum Reply {}
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply {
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

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply {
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

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Describe: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Describe.Data?

        public init(code: Int64? = nil, data: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Describe.Data? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply {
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

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply {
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

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferReplica: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var data: JSON?

        public init(code: Int64? = nil, data: JSON? = nil) {
            self.code = code
            self.data = data
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Create.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Limits: Hashable, Sendable, JSON.Coded {
        public var nodeNum: Int64?

        public init(nodeNum: Int64? = nil) {
            self.nodeNum = nodeNum
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Create.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodeFilter: Hashable, Sendable, JSON.Coded {
        public var nodeLabels: JSON?

        public init(nodeLabels: JSON? = nil) {
            self.nodeLabels = nodeLabels
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Create.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Requests: Hashable, Sendable, JSON.Coded {
        public var nodeNum: Int64?

        public init(nodeNum: Int64? = nil) {
            self.nodeNum = nodeNum
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Create.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferFrom: Hashable, Sendable, JSON.Coded {
        public var resourceGroup: String

        public init(resourceGroup: String) {
            self.resourceGroup = resourceGroup
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Create.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferTo: Hashable, Sendable, JSON.Coded {
        public var resourceGroup: String

        public init(resourceGroup: String) {
            self.resourceGroup = resourceGroup
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var limits: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Create.Config.Limits
        public var requests: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Create.Config.Requests
        public var transferFrom: [ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Create.Config.TransferFrom]
        public var transferTo: [ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Create.Config.TransferTo]
        public var nodeFilter: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Create.Config.NodeFilter?

        public init(
            limits: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Create.Config.Limits,
            requests: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Create.Config.Requests,
            transferFrom: [ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Create.Config.TransferFrom],
            transferTo: [ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Create.Config.TransferTo],
            nodeFilter: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Create.Config.NodeFilter? = nil
        ) {
            self.limits = limits
            self.requests = requests
            self.transferFrom = transferFrom
            self.transferTo = transferTo
            self.nodeFilter = nodeFilter
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Alter.ResourceGroups.ResourceGroupName {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Requests: Hashable, Sendable, JSON.Coded {
        public var nodeNum: Int64?

        public init(nodeNum: Int64? = nil) {
            self.nodeNum = nodeNum
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Alter.ResourceGroups.ResourceGroupName {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Limits: Hashable, Sendable, JSON.Coded {
        public var nodeNum: Int64?

        public init(nodeNum: Int64? = nil) {
            self.nodeNum = nodeNum
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Alter.ResourceGroups.ResourceGroupName {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferFrom: Hashable, Sendable, JSON.Coded {
        public var resourceGroup: String?

        public init(resourceGroup: String? = nil) {
            self.resourceGroup = resourceGroup
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Alter.ResourceGroups.ResourceGroupName {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferTo: Hashable, Sendable, JSON.Coded {
        public var resourceGroup: String?

        public init(resourceGroup: String? = nil) {
            self.resourceGroup = resourceGroup
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Alter.ResourceGroups {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceGroupName: Hashable, Sendable, JSON.Coded {
        public var requests: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Alter.ResourceGroups.ResourceGroupName.Requests?
        public var limits: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Alter.ResourceGroups.ResourceGroupName.Limits?
        public var transferFrom: [ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Alter.ResourceGroups.ResourceGroupName.TransferFrom]?
        public var transferTo: [ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Alter.ResourceGroups.ResourceGroupName.TransferTo]?

        public init(
            requests: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Alter.ResourceGroups.ResourceGroupName.Requests? = nil,
            limits: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Alter.ResourceGroups.ResourceGroupName.Limits? = nil,
            transferFrom: [ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Alter.ResourceGroups.ResourceGroupName.TransferFrom]? = nil,
            transferTo: [ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Alter.ResourceGroups.ResourceGroupName.TransferTo]? = nil
        ) {
            self.requests = requests
            self.limits = limits
            self.transferFrom = transferFrom
            self.transferTo = transferTo
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Alter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceGroups: Hashable, Sendable, JSON.Coded {
        @Named("<resource_group_name>")
        public var resourceGroupName: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Alter.ResourceGroups.ResourceGroupName?

        public init(resourceGroupName: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Alter.ResourceGroups.ResourceGroupName? = nil) {
            self.resourceGroupName = resourceGroupName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Describe.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Limits: Hashable, Sendable, JSON.Coded {
        public var nodeNum: Int64?

        public init(nodeNum: Int64? = nil) {
            self.nodeNum = nodeNum
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Describe.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodeFilter: Hashable, Sendable, JSON.Coded {
        public var nodeLabels: JSON?

        public init(nodeLabels: JSON? = nil) {
            self.nodeLabels = nodeLabels
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Describe.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Requests: Hashable, Sendable, JSON.Coded {
        public var nodeNum: Int64?

        public init(nodeNum: Int64? = nil) {
            self.nodeNum = nodeNum
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Describe.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferFrom: Hashable, Sendable, JSON.Coded {
        public var resourceGroup: String

        public init(resourceGroup: String) {
            self.resourceGroup = resourceGroup
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Describe.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferTo: Hashable, Sendable, JSON.Coded {
        public var resourceGroup: String

        public init(resourceGroup: String) {
            self.resourceGroup = resourceGroup
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Describe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var limits: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Describe.Config.Limits
        public var requests: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Describe.Config.Requests
        public var transferFrom: [ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Describe.Config.TransferFrom]
        public var transferTo: [ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Describe.Config.TransferTo]
        public var nodeFilter: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Describe.Config.NodeFilter?

        public init(
            limits: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Describe.Config.Limits,
            requests: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Describe.Config.Requests,
            transferFrom: [ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Describe.Config.TransferFrom],
            transferTo: [ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Describe.Config.TransferTo],
            nodeFilter: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Describe.Config.NodeFilter? = nil
        ) {
            self.limits = limits
            self.requests = requests
            self.transferFrom = transferFrom
            self.transferTo = transferTo
            self.nodeFilter = nodeFilter
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Describe.Data.ResourceGroups.ResourceGroupName {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Requests: Hashable, Sendable, JSON.Coded {
        public var nodeNum: Int64?

        public init(nodeNum: Int64? = nil) {
            self.nodeNum = nodeNum
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Describe.Data.ResourceGroups.ResourceGroupName {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Limits: Hashable, Sendable, JSON.Coded {
        public var nodeNum: Int64?

        public init(nodeNum: Int64? = nil) {
            self.nodeNum = nodeNum
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Describe.Data.ResourceGroups.ResourceGroupName {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferFrom: Hashable, Sendable, JSON.Coded {
        public var resourceGroup: String?

        public init(resourceGroup: String? = nil) {
            self.resourceGroup = resourceGroup
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Describe.Data.ResourceGroups.ResourceGroupName {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferTo: Hashable, Sendable, JSON.Coded {
        public var resourceGroup: String?

        public init(resourceGroup: String? = nil) {
            self.resourceGroup = resourceGroup
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Describe.Data.ResourceGroups {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceGroupName: Hashable, Sendable, JSON.Coded {
        public var requests: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Describe.Data.ResourceGroups.ResourceGroupName.Requests?
        public var limits: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Describe.Data.ResourceGroups.ResourceGroupName.Limits?
        public var transferFrom: [ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Describe.Data.ResourceGroups.ResourceGroupName.TransferFrom]?
        public var transferTo: [ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Describe.Data.ResourceGroups.ResourceGroupName.TransferTo]?

        public init(
            requests: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Describe.Data.ResourceGroups.ResourceGroupName.Requests? = nil,
            limits: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Describe.Data.ResourceGroups.ResourceGroupName.Limits? = nil,
            transferFrom: [ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Describe.Data.ResourceGroups.ResourceGroupName.TransferFrom]? = nil,
            transferTo: [ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Describe.Data.ResourceGroups.ResourceGroupName.TransferTo]? = nil
        ) {
            self.requests = requests
            self.limits = limits
            self.transferFrom = transferFrom
            self.transferTo = transferTo
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Describe.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceGroups: Hashable, Sendable, JSON.Coded {
        @Named("<resource_group_name>")
        public var resourceGroupName: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Describe.Data.ResourceGroups.ResourceGroupName?

        public init(resourceGroupName: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Describe.Data.ResourceGroups.ResourceGroupName? = nil) {
            self.resourceGroupName = resourceGroupName
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Describe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var resourceGroups: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Describe.Data.ResourceGroups?

        public init(resourceGroups: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Describe.Data.ResourceGroups? = nil) {
            self.resourceGroups = resourceGroups
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Drop.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Limits: Hashable, Sendable, JSON.Coded {
        public var nodeNum: Int64?

        public init(nodeNum: Int64? = nil) {
            self.nodeNum = nodeNum
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Drop.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodeFilter: Hashable, Sendable, JSON.Coded {
        public var nodeLabels: JSON?

        public init(nodeLabels: JSON? = nil) {
            self.nodeLabels = nodeLabels
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Drop.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Requests: Hashable, Sendable, JSON.Coded {
        public var nodeNum: Int64?

        public init(nodeNum: Int64? = nil) {
            self.nodeNum = nodeNum
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Drop.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferFrom: Hashable, Sendable, JSON.Coded {
        public var resourceGroup: String

        public init(resourceGroup: String) {
            self.resourceGroup = resourceGroup
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Drop.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferTo: Hashable, Sendable, JSON.Coded {
        public var resourceGroup: String

        public init(resourceGroup: String) {
            self.resourceGroup = resourceGroup
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Drop {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var limits: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Drop.Config.Limits
        public var requests: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Drop.Config.Requests
        public var transferFrom: [ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Drop.Config.TransferFrom]
        public var transferTo: [ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Drop.Config.TransferTo]
        public var nodeFilter: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Drop.Config.NodeFilter?

        public init(
            limits: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Drop.Config.Limits,
            requests: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Drop.Config.Requests,
            transferFrom: [ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Drop.Config.TransferFrom],
            transferTo: [ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Drop.Config.TransferTo],
            nodeFilter: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Drop.Config.NodeFilter? = nil
        ) {
            self.limits = limits
            self.requests = requests
            self.transferFrom = transferFrom
            self.transferTo = transferTo
            self.nodeFilter = nodeFilter
        }
    }
}
