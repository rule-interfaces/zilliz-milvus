public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ZillizMilvusContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Vectordb: Vectordb.Interface, Sendable {
        public protocol Interface {
            var entities: ZillizMilvusContracts.API.V2.Vectordb.Entities { get }
            var collections: ZillizMilvusContracts.API.V2.Vectordb.Collections { get }
            var common: ZillizMilvusContracts.API.V2.Vectordb.Common { get }
            var jobs: ZillizMilvusContracts.API.V2.Vectordb.Jobs { get }
            var databases: ZillizMilvusContracts.API.V2.Vectordb.Databases { get }
            var indexes: ZillizMilvusContracts.API.V2.Vectordb.Indexes { get }
            var partitions: ZillizMilvusContracts.API.V2.Vectordb.Partitions { get }
            var roles: ZillizMilvusContracts.API.V2.Vectordb.Roles { get }
            var resourceGroups: ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups { get }
            var aliases: ZillizMilvusContracts.API.V2.Vectordb.Aliases { get }
            var users: ZillizMilvusContracts.API.V2.Vectordb.Users { get }
            var privilegeGroups: ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups { get }
            var fileResources: ZillizMilvusContracts.API.V2.Vectordb.FileResources { get }
        }
    }
}

extension ZillizMilvusContracts.API.V2.Vectordb: HTTP.Interface {}
