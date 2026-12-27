#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Zilliz_Milvus

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("ZillizMilvusContracts.API.V1.Vector.Collections.List.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V1.Vector.Collections.List.route) }
            Self.record("ZillizMilvusContracts.API.V1.Vector.Collections.Create.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V1.Vector.Collections.Create.route) }
            Self.record("ZillizMilvusContracts.API.V1.Vector.Collections.Describe.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V1.Vector.Collections.Describe.route) }
            Self.record("ZillizMilvusContracts.API.V1.Vector.Collections.Drop.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V1.Vector.Collections.Drop.route) }
            Self.record("ZillizMilvusContracts.API.V1.Vector.Delete.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V1.Vector.Delete.route) }
            Self.record("ZillizMilvusContracts.API.V1.Vector.Insert.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V1.Vector.Insert.route) }
            Self.record("ZillizMilvusContracts.API.V1.Vector.Upsert.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V1.Vector.Upsert.route) }
            Self.record("ZillizMilvusContracts.API.V1.Vector.Search.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V1.Vector.Search.route) }
            Self.record("ZillizMilvusContracts.API.V1.Vector.Query.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V1.Vector.Query.route) }
            Self.record("ZillizMilvusContracts.API.V1.Vector.Get.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V1.Vector.Get.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Entities.Delete.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Entities.Delete.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Entities.Insert.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Entities.Insert.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Entities.Upsert.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Entities.Upsert.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Entities.Query.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Entities.Query.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Entities.Search.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Entities.Search.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Entities.HybridSearch.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Entities.HybridSearch.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Entities.Get.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Entities.Get.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Add.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Add.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.AlterProperties.route", expected: 3) {
                Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.AlterProperties.route)
            }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Drop.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Drop.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Add.route", expected: 2) {
                Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Add.route)
            }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Collections.List.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Collections.List.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Collections.Create.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Collections.Create.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Collections.Flush.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Collections.Flush.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Collections.Compact.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Collections.Compact.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Collections.GetCompactionState.route", expected: 3) {
                Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Collections.GetCompactionState.route)
            }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Collections.Describe.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Collections.Describe.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Collections.Drop.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Collections.Drop.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Collections.Truncate.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Collections.Truncate.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Collections.Has.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Collections.Has.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Collections.GetStats.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Collections.GetStats.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Collections.RefreshLoad.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Collections.RefreshLoad.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Collections.AlterProperties.route", expected: 3) {
                Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Collections.AlterProperties.route)
            }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Collections.DropProperties.route", expected: 2) {
                Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Collections.DropProperties.route)
            }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Collections.Rename.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Collections.Rename.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Collections.Load.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Collections.Load.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Collections.Release.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Collections.Release.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Collections.GetLoadState.route", expected: 2) {
                Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Collections.GetLoadState.route)
            }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Collections.AddFunction.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Collections.AddFunction.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Collections.AlterFunction.route", expected: 2) {
                Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Collections.AlterFunction.route)
            }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Collections.DropFunction.route", expected: 2) {
                Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Collections.DropFunction.route)
            }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Collections.AddFunctionField.route", expected: 3) {
                Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Collections.AddFunctionField.route)
            }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Collections.DropFunctionField.route", expected: 3) {
                Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Collections.DropFunctionField.route)
            }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Common.RunAnalyzer.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Common.RunAnalyzer.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Refresh.route", expected: 3) {
                Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Refresh.route)
            }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Describe.route", expected: 3) {
                Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Describe.route)
            }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.List.route", expected: 3) {
                Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.List.route)
            }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Create.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Create.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.List.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.List.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.GetProgress.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.GetProgress.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Describe.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Describe.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Abort.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Abort.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Commit.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Commit.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Describe.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Describe.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Export.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Export.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.List.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.List.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.RestoreExternal.route", expected: 3) {
                Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.RestoreExternal.route)
            }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Databases.Create.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Databases.Create.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Databases.List.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Databases.List.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Databases.Describe.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Databases.Describe.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Databases.Alter.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Databases.Alter.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Databases.DropProperties.route", expected: 2) {
                Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Databases.DropProperties.route)
            }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Databases.Drop.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Databases.Drop.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Databases.AlterProperties.route", expected: 3) {
                Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Databases.AlterProperties.route)
            }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Indexes.Create.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Indexes.Create.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Indexes.Describe.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Indexes.Describe.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Indexes.AlterProperties.route", expected: 3) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Indexes.AlterProperties.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Indexes.DropProperties.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Indexes.DropProperties.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Indexes.Drop.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Indexes.Drop.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Indexes.List.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Indexes.List.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Partitions.List.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Partitions.List.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Partitions.Create.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Partitions.Create.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Partitions.Load.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Partitions.Load.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Partitions.Release.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Partitions.Release.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Partitions.Has.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Partitions.Has.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Partitions.GetStats.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Partitions.GetStats.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Partitions.Drop.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Partitions.Drop.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Roles.List.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Roles.List.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Roles.Describe.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Roles.Describe.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Roles.Create.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Roles.Create.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Roles.GrantPrivilege.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Roles.GrantPrivilege.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Roles.RevokePrivilege.route", expected: 3) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Roles.RevokePrivilege.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Roles.Drop.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Roles.Drop.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Roles.GrantPrivilegeV2.route", expected: 3) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Roles.GrantPrivilegeV2.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Roles.RevokePrivilegeV2.route", expected: 3) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Roles.RevokePrivilegeV2.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Roles.Alter.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Roles.Alter.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Create.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Create.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Alter.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Alter.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Describe.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Describe.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.List.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.List.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Drop.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Drop.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.TransferReplica.route", expected: 3) {
                Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.TransferReplica.route)
            }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Aliases.List.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Aliases.List.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Aliases.Describe.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Aliases.Describe.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Aliases.Alter.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Aliases.Alter.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Aliases.Drop.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Aliases.Drop.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Aliases.Create.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Aliases.Create.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Users.Create.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Users.Create.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Users.Describe.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Users.Describe.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Users.List.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Users.List.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Users.Drop.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Users.Drop.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Users.UpdatePassword.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Users.UpdatePassword.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Users.GrantRole.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Users.GrantRole.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.Users.RevokeRole.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.Users.RevokeRole.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Create.route", expected: 3) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Create.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Drop.route", expected: 3) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Drop.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.List.route", expected: 3) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.List.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.AddPrivilegesToGroup.route", expected: 4) {
                Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.AddPrivilegesToGroup.route)
            }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.RemovePrivilegesFromGroup.route", expected: 4) {
                Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.RemovePrivilegesFromGroup.route)
            }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.FileResources.Add.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.FileResources.Add.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.FileResources.List.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.FileResources.List.route) }
            Self.record("ZillizMilvusContracts.API.V2.Vectordb.FileResources.Remove.route", expected: 2) { Benchmark.consume(ZillizMilvusContracts.API.V2.Vectordb.FileResources.Remove.route) }
        }
    }
#endif
