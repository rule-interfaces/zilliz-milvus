# zilliz-milvus

An unofficial interface for the Zilliz API. Not affiliated with or endorsed by Zilliz.

Use this package when a program stores and searches vectors in Milvus over its REST API.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/zilliz-milvus", branch: "main")`
- `.product(name: "Zilliz Milvus", package: "zilliz-milvus")`
- `.product(name: "Zilliz Milvus HTTP Client", package: "zilliz-milvus")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Zilliz Milvus Test Support", package: "zilliz-milvus")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Start

The generated code follows Milvus's server where the description differs from it: a call may refuse with status 200, which is thrown as `Zilliz.Milvus.Failure.refused`; the data of a search may be a vector, a text or a sparse vector; and the other corrections in `Tests/Fixtures/profile.json`. A token is sent as it is, also `root:Milvus`. `swift run --traits Generator "Zilliz Milvus Generator" generate --description Tests/Fixtures/02-collection-operations.json` writes the code again, and `coverage` in the place of `generate` lists what is missing.

## Products

- `Zilliz Milvus` (library)
- `Zilliz Milvus HTTP Client` (library)
- `Zilliz Milvus Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Zilliz_Milvus

- `Zilliz.Milvus.API` (typealias)
- `Zilliz.Milvus.Path` (struct)
- `Zilliz.Milvus.Path.V1` (struct)
- `Zilliz.Milvus.Path.V1.Vector` (struct)
- `Zilliz.Milvus.Path.V1.Vector.Collections` (struct)
- `Zilliz.Milvus.Path.V2` (struct)
- `Zilliz.Milvus.Path.V2.Vectordb` (struct)
- `Zilliz.Milvus.Path.V2.Vectordb.Aliases` (struct)
- `Zilliz.Milvus.Path.V2.Vectordb.Collections` (struct)
- `Zilliz.Milvus.Path.V2.Vectordb.Collections.Fields` (struct)
- `Zilliz.Milvus.Path.V2.Vectordb.Collections.StructFields` (struct)
- `Zilliz.Milvus.Path.V2.Vectordb.Common` (struct)
- `Zilliz.Milvus.Path.V2.Vectordb.Databases` (struct)
- `Zilliz.Milvus.Path.V2.Vectordb.Entities` (struct)
- `Zilliz.Milvus.Path.V2.Vectordb.FileResources` (struct)
- `Zilliz.Milvus.Path.V2.Vectordb.Indexes` (struct)
- `Zilliz.Milvus.Path.V2.Vectordb.Jobs` (struct)
- `Zilliz.Milvus.Path.V2.Vectordb.Jobs.ExternalCollection` (struct)
- `Zilliz.Milvus.Path.V2.Vectordb.Jobs.Import` (struct)
- `Zilliz.Milvus.Path.V2.Vectordb.Jobs.Snapshot` (struct)
- `Zilliz.Milvus.Path.V2.Vectordb.Partitions` (struct)
- `Zilliz.Milvus.Path.V2.Vectordb.PrivilegeGroups` (struct)
- `Zilliz.Milvus.Path.V2.Vectordb.ResourceGroups` (struct)
- `Zilliz.Milvus.Path.V2.Vectordb.Roles` (struct)
- `Zilliz.Milvus.Path.V2.Vectordb.Users` (struct)
- `Zilliz.Milvus.Token` (struct)
- `ZillizMilvusContracts` (enum)
- `ZillizMilvusContracts.API` (struct)
- `ZillizMilvusContracts.API.Interface` (protocol)
- `ZillizMilvusContracts.API.V1` (struct)
- `ZillizMilvusContracts.API.V1.Interface` (protocol)
- `ZillizMilvusContracts.API.V1.Vector` (struct)
- `ZillizMilvusContracts.API.V1.Vector.Collections` (struct)
- `ZillizMilvusContracts.API.V1.Vector.Collections.Interface` (protocol)
- `ZillizMilvusContracts.API.V1.Vector.Collections.Reply` (enum)
- `ZillizMilvusContracts.API.V1.Vector.Collections.Reply.Create` (struct)
- `ZillizMilvusContracts.API.V1.Vector.Collections.Reply.Describe` (struct)
- `ZillizMilvusContracts.API.V1.Vector.Collections.Reply.Describe.Data` (struct)
- `ZillizMilvusContracts.API.V1.Vector.Collections.Reply.Describe.Data.Fields` (struct)
- `ZillizMilvusContracts.API.V1.Vector.Collections.Reply.Describe.Data.Indexes` (struct)
- `ZillizMilvusContracts.API.V1.Vector.Collections.Reply.Describe.Data.Load` (enum)
- `ZillizMilvusContracts.API.V1.Vector.Collections.Reply.Drop` (struct)
- `ZillizMilvusContracts.API.V1.Vector.Collections.Reply.List` (struct)
- `ZillizMilvusContracts.API.V1.Vector.Collections.Request` (enum)
- `ZillizMilvusContracts.API.V1.Vector.Collections.Request.Create` (struct)
- `ZillizMilvusContracts.API.V1.Vector.Collections.Request.Create.MetricType` (enum)
- `ZillizMilvusContracts.API.V1.Vector.Collections.Request.DescribeQuery` (struct)
- `ZillizMilvusContracts.API.V1.Vector.Collections.Request.Drop` (struct)
- `ZillizMilvusContracts.API.V1.Vector.Collections.Request.ListQuery` (struct)
- `ZillizMilvusContracts.API.V1.Vector.Interface` (protocol)
- `ZillizMilvusContracts.API.V1.Vector.Reply` (enum)
- `ZillizMilvusContracts.API.V1.Vector.Reply.Delete` (struct)
- `ZillizMilvusContracts.API.V1.Vector.Reply.Get` (struct)
- `ZillizMilvusContracts.API.V1.Vector.Reply.Insert` (struct)
- `ZillizMilvusContracts.API.V1.Vector.Reply.Insert.Data` (struct)
- `ZillizMilvusContracts.API.V1.Vector.Reply.Query` (struct)
- `ZillizMilvusContracts.API.V1.Vector.Reply.Search` (struct)
- `ZillizMilvusContracts.API.V1.Vector.Reply.Search.Data` (struct)
- `ZillizMilvusContracts.API.V1.Vector.Reply.Upsert` (struct)
- `ZillizMilvusContracts.API.V1.Vector.Reply.Upsert.Data` (struct)
- `ZillizMilvusContracts.API.V1.Vector.Request` (enum)
- `ZillizMilvusContracts.API.V1.Vector.Request.Delete` (struct)
- `ZillizMilvusContracts.API.V1.Vector.Request.Delete.Id` (enum)
- `ZillizMilvusContracts.API.V1.Vector.Request.Get` (struct)
- `ZillizMilvusContracts.API.V1.Vector.Request.Get.Id` (enum)
- `ZillizMilvusContracts.API.V1.Vector.Request.Insert` (struct)
- `ZillizMilvusContracts.API.V1.Vector.Request.Insert.Data` (enum)
- `ZillizMilvusContracts.API.V1.Vector.Request.Query` (struct)
- `ZillizMilvusContracts.API.V1.Vector.Request.Search` (struct)
- `ZillizMilvusContracts.API.V1.Vector.Request.Search.Params` (struct)
- `ZillizMilvusContracts.API.V1.Vector.Request.Upsert` (struct)
- `ZillizMilvusContracts.API.V1.Vector.Request.Upsert.Data` (enum)
- `ZillizMilvusContracts.API.V2` (struct)
- `ZillizMilvusContracts.API.V2.Interface` (protocol)
- `ZillizMilvusContracts.API.V2.Vectordb` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Aliases` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Aliases.Interface` (protocol)
- `ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply.Alter` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply.Create` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply.Describe` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply.Describe.Data` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply.Drop` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Aliases.Reply.List` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Aliases.Request` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Aliases.Request.Alter` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Aliases.Request.Create` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Aliases.Request.Describe` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Aliases.Request.Drop` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Aliases.Request.List` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Interface` (protocol)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Reply` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Reply.Add` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Reply.AlterProperties` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Reply.Drop` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Request` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Request.Add` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Request.AlterProperties` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Request.AlterProperties.FieldParams` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields.Request.Drop` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Interface` (protocol)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.AddFunction` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.AddFunctionField` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.AlterFunction` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.AlterProperties` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Compact` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Compact.Data` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Create` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Drop` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.DropFunction` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.DropFunctionField` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.DropProperties` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Flush` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.GetCompactionState` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.GetCompactionState.Data` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.GetLoadState` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.GetLoadState.Data` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.GetStats` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.GetStats.Data` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Has` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Has.Data` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.List` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Load` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.RefreshLoad` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Release` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Rename` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Reply.Truncate` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Request` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AddFunction` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AddFunction.Function` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AddFunction.Function.TypeValue` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AddFunctionField` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AddFunctionField.Function` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AddFunctionField.Function.TypeValue` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AlterFunction` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AlterFunction.Function` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AlterFunction.Function.TypeValue` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.AlterProperties` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Compact` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Describe` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Drop` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.DropFunction` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.DropFunctionField` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.DropProperties` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.DropProperties.PropertyKeys` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Flush` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.GetCompactionState` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.GetLoadState` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.GetStats` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Has` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.List` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Load` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.RefreshLoad` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Release` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Rename` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.Request.Truncate` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Interface` (protocol)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Reply` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Reply.Add` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Request` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Request.Add` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Request.Add.Schema` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Request.Add.Schema.DataType` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Request.Add.Schema.ElementDataType` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields.Request.Add.Schema.ElementTypeParams` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Common` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Common.Interface` (protocol)
- `ZillizMilvusContracts.API.V2.Vectordb.Common.Reply` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Common.Reply.RunAnalyzer` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Common.Reply.RunAnalyzer.Data` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Common.Request` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Common.Request.RunAnalyzer` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Databases` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Databases.Interface` (protocol)
- `ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.Alter` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.AlterProperties` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.Create` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.Describe` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.Describe.Data` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.Describe.Data.Properties` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.Describe.Data.Properties.Key` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.Drop` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.DropProperties` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Databases.Reply.List` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Databases.Request` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.Alter` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.Alter.Properties` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.AlterProperties` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.Create` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.Create.Properties` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.Describe` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.Drop` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.DropProperties` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.DropProperties.PropertyKeys` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Databases.Request.List` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Interface` (protocol)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Delete` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Delete.Data` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Get` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Get.Data` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Get.Data.Id` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.HybridSearch` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.HybridSearch.Data` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.HybridSearch.Data.Id` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Insert` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Insert.Data` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Insert.Data.InsertIds` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Query` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Query.Data` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Query.Data.Id` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Search` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Search.Data` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Search.Data.Buckets` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Search.Data.Buckets.Key` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Search.Data.Buckets.Metrics` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Search.Data.Id` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Upsert` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Upsert.Data` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Reply.Upsert.Data.UpsertIds` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Delete` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Get` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Get.ConsistencyLevel` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Get.Id` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.GetHeaders` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.GetHeaders.Values` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.GetHeaders.Values.AcceptTypeFloatVectorEncoding` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.ConsistencyLevel` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.FunctionChains` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.FunctionChains.Ops` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.FunctionChains.Ops.Expr` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.FunctionChains.Ops.Expr.Args` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.FunctionScore` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.FunctionScore.Functions` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.FunctionScore.Functions.TypeValue` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Rerank` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Rerank.Params` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Rerank.Strategy` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Search` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Search.Data` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Search.FunctionChains` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Search.FunctionChains.Ops` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Search.FunctionChains.Ops.Expr` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Search.FunctionChains.Ops.Expr.Args` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Search.MetricType` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearch.Search.Params` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearchHeaders` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearchHeaders.Values` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.HybridSearchHeaders.Values.AcceptTypeFloatVectorEncoding` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Insert` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Insert.FieldOps` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Insert.WriteCondition` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Query` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Query.ConsistencyLevel` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.QueryHeaders` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.QueryHeaders.Values` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.QueryHeaders.Values.AcceptTypeFloatVectorEncoding` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.ConsistencyLevel` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.Data` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.FunctionChains` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.FunctionChains.Ops` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.FunctionChains.Ops.Expr` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.FunctionChains.Ops.Expr.Args` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.FunctionScore` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.FunctionScore.Functions` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.FunctionScore.Functions.TypeValue` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.SearchParams` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.SearchParams.MetricType` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Search.SearchParams.Params` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.SearchHeaders` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.SearchHeaders.Values` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.SearchHeaders.Values.AcceptTypeFloatVectorEncoding` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Upsert` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Upsert.FieldOps` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Upsert.FieldOps.Op` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Entities.Request.Upsert.WriteCondition` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.FileResources` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.FileResources.Interface` (protocol)
- `ZillizMilvusContracts.API.V2.Vectordb.FileResources.Reply` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.FileResources.Reply.Add` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.FileResources.Reply.List` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.FileResources.Reply.List.Data` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.FileResources.Reply.Remove` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.FileResources.Request` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.FileResources.Request.Add` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.FileResources.Request.List` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.FileResources.Request.Remove` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Indexes` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Indexes.Interface` (protocol)
- `ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.AlterProperties` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.Create` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.Describe` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.Describe.Data` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.Describe.Data.IndexParams` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.Describe.Data.Warmup` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.Drop` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.DropProperties` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Indexes.Reply.List` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.AlterProperties` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.AlterProperties.Properties` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.Create` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.Create.IndexParams` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.Create.IndexParams.MetricType` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.Create.IndexParams.Params` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.Describe` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.Drop` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.DropProperties` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.DropProperties.PropertyKeys` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Indexes.Request.List` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Interface` (protocol)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Interface` (protocol)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.Describe` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.Describe.Data` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.Describe.Data.State` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.List` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.List.Data` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.List.Data.Records` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.List.Data.Records.State` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.Refresh` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Reply.Refresh.Data` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Request` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Request.Describe` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Request.List` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection.Request.Refresh` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Interface` (protocol)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Abort` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Commit` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Create` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Create.Data` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Describe` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Describe.Data` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Describe.Data.Details` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Describe.Data.Details.State` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.Describe.Data.State` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.GetProgress` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.GetProgress.Data` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.GetProgress.Data.Details` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.GetProgress.Data.Details.State` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.GetProgress.Data.State` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.List` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.List.Data` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.List.Data.Records` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Reply.List.Data.Records.State` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request.Abort` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request.Commit` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request.Create` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request.CreateHeaders` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request.CreateHeaders.Values` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request.Describe` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request.GetProgress` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import.Request.List` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Interface` (protocol)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Interface` (protocol)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.Describe` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.Describe.Data` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.Export` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.Export.Data` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.List` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.List.Data` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.List.Data.Records` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.RestoreExternal` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Reply.RestoreExternal.Data` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Request` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Request.Describe` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Request.Export` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Request.List` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot.Request.RestoreExternal` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Partitions` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Partitions.Interface` (protocol)
- `ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.Create` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.Drop` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.GetStats` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.GetStats.Data` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.Has` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.Has.Data` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.List` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.Load` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Partitions.Reply.Release` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request.Create` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request.Drop` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request.GetStats` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request.Has` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request.List` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request.Load` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Partitions.Request.Release` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Interface` (protocol)
- `ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply.AddPrivilegesToGroup` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply.Create` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply.Drop` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply.List` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply.List.Data` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply.List.Data.PrivilegeGroups` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Reply.RemovePrivilegesFromGroup` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Request` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Request.AddPrivilegesToGroup` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Request.Create` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Request.Drop` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Request.List` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups.Request.RemovePrivilegesFromGroup` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Interface` (protocol)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Alter` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Create` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Describe` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Describe.Data` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Describe.Data.ResourceGroups` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Describe.Data.ResourceGroups.ResourceGroupName` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Describe.Data.ResourceGroups.ResourceGroupName.Limits` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Describe.Data.ResourceGroups.ResourceGroupName.Requests` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Describe.Data.ResourceGroups.ResourceGroupName.TransferFrom` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Describe.Data.ResourceGroups.ResourceGroupName.TransferTo` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.Drop` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.List` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Reply.TransferReplica` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Alter` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Alter.ResourceGroups` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Alter.ResourceGroups.ResourceGroupName` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Alter.ResourceGroups.ResourceGroupName.Limits` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Alter.ResourceGroups.ResourceGroupName.Requests` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Alter.ResourceGroups.ResourceGroupName.TransferFrom` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Alter.ResourceGroups.ResourceGroupName.TransferTo` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Create` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Create.Config` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Create.Config.Limits` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Create.Config.NodeFilter` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Create.Config.Requests` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Create.Config.TransferFrom` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Create.Config.TransferTo` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Describe` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Describe.Config` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Describe.Config.Limits` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Describe.Config.NodeFilter` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Describe.Config.Requests` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Describe.Config.TransferFrom` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Describe.Config.TransferTo` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Drop` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Drop.Config` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Drop.Config.Limits` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Drop.Config.NodeFilter` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Drop.Config.Requests` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Drop.Config.TransferFrom` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.Drop.Config.TransferTo` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.List` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups.Request.TransferReplica` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Roles` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Roles.Interface` (protocol)
- `ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.Alter` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.Create` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.Describe` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.Describe.Data` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.Drop` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.GrantPrivilege` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.GrantPrivilegeV2` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.List` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.RevokePrivilege` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Roles.Reply.RevokePrivilegeV2` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Roles.Request` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.Alter` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.Create` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.Describe` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.Drop` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.GrantPrivilege` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.GrantPrivilegeV2` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.List` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.RevokePrivilege` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Roles.Request.RevokePrivilegeV2` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Users` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Users.Interface` (protocol)
- `ZillizMilvusContracts.API.V2.Vectordb.Users.Reply` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.Create` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.Describe` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.Drop` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.GrantRole` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.List` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.RevokeRole` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Users.Reply.UpdatePassword` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Users.Request` (enum)
- `ZillizMilvusContracts.API.V2.Vectordb.Users.Request.Create` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Users.Request.Describe` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Users.Request.Drop` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Users.Request.GrantRole` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Users.Request.List` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Users.Request.RevokeRole` (struct)
- `ZillizMilvusContracts.API.V2.Vectordb.Users.Request.UpdatePassword` (struct)

### Zilliz_Milvus_Test_Support

- `ZillizMilvusContracts.API.Laws` (enum)

### Zilliz_Milvus_Types

- `77` (generated declarations)

## Operations

### `ZillizMilvusContracts.API.V1.Vector`

- `delete(_:)`: `POST /v1/vector/delete`
- `insert(_:)`: `POST /v1/vector/insert`
- `upsert(_:)`: `POST /v1/vector/upsert`
- `search(_:)`: `POST /v1/vector/search`
- `query(_:)`: `POST /v1/vector/query`
- `get(_:)`: `POST /v1/vector/get`

### `ZillizMilvusContracts.API.V1.Vector.Collections`

- `list(_:)`: `GET /v1/vector/collections`
- `create(_:)`: `POST /v1/vector/collections/create`
- `describe(_:)`: `GET /v1/vector/collections/describe`
- `drop(_:)`: `POST /v1/vector/collections/drop`

### `ZillizMilvusContracts.API.V2.Vectordb.Aliases`

- `list(_:)`: `POST /v2/vectordb/aliases/list`
- `describe(_:)`: `POST /v2/vectordb/aliases/describe`
- `alter(_:)`: `POST /v2/vectordb/aliases/alter`
- `drop(_:)`: `POST /v2/vectordb/aliases/drop`
- `create(_:)`: `POST /v2/vectordb/aliases/create`

### `ZillizMilvusContracts.API.V2.Vectordb.Collections`

- `list(_:)`: `POST /v2/vectordb/collections/list`
- `create(_:)`: `POST /v2/vectordb/collections/create`
- `flush(_:)`: `POST /v2/vectordb/collections/flush`
- `compact(_:)`: `POST /v2/vectordb/collections/compact`
- `getCompactionState(_:)`: `POST /v2/vectordb/collections/get_compaction_state`
- `describe(_:)`: `POST /v2/vectordb/collections/describe`
- `drop(_:)`: `POST /v2/vectordb/collections/drop`
- `truncate(_:)`: `POST /v2/vectordb/collections/truncate`
- `has(_:)`: `POST /v2/vectordb/collections/has`
- `getStats(_:)`: `POST /v2/vectordb/collections/get_stats`
- `refreshLoad(_:)`: `POST /v2/vectordb/collections/refresh_load`
- `alterProperties(_:)`: `POST /v2/vectordb/collections/alter_properties`
- `dropProperties(_:)`: `POST /v2/vectordb/collections/drop_properties`
- `rename(_:)`: `POST /v2/vectordb/collections/rename`
- `load(_:)`: `POST /v2/vectordb/collections/load`
- `release(_:)`: `POST /v2/vectordb/collections/release`
- `getLoadState(_:)`: `POST /v2/vectordb/collections/get_load_state`
- `addFunction(_:)`: `POST /v2/vectordb/collections/add_function`
- `alterFunction(_:)`: `POST /v2/vectordb/collections/alter_function`
- `dropFunction(_:)`: `POST /v2/vectordb/collections/drop_function`
- `addFunctionField(_:)`: `POST /v2/vectordb/collections/add_function_field`
- `dropFunctionField(_:)`: `POST /v2/vectordb/collections/drop_function_field`

### `ZillizMilvusContracts.API.V2.Vectordb.Collections.Fields`

- `add(_:)`: `POST /v2/vectordb/collections/fields/add`
- `alterProperties(_:)`: `POST /v2/vectordb/collections/fields/alter_properties`
- `drop(_:)`: `POST /v2/vectordb/collections/fields/drop`

### `ZillizMilvusContracts.API.V2.Vectordb.Collections.StructFields`

- `add(_:)`: `POST /v2/vectordb/collections/struct_fields/add`

### `ZillizMilvusContracts.API.V2.Vectordb.Common`

- `runAnalyzer(_:)`: `POST /v2/vectordb/common/run_analyzer`

### `ZillizMilvusContracts.API.V2.Vectordb.Databases`

- `create(_:)`: `POST /v2/vectordb/databases/create`
- `list(_:)`: `POST /v2/vectordb/databases/list`
- `describe(_:)`: `POST /v2/vectordb/databases/describe`
- `alter(_:)`: `POST /v2/vectordb/databases/alter`
- `dropProperties(_:)`: `POST /v2/vectordb/databases/drop_properties`
- `drop(_:)`: `POST /v2/vectordb/databases/drop`
- `alterProperties(_:)`: `POST /v2/vectordb/databases/alter_properties`

### `ZillizMilvusContracts.API.V2.Vectordb.Entities`

- `delete(_:)`: `POST /v2/vectordb/entities/delete`
- `insert(_:)`: `POST /v2/vectordb/entities/insert`
- `upsert(_:)`: `POST /v2/vectordb/entities/upsert`
- `query(_:_:)`: `POST /v2/vectordb/entities/query`
- `search(_:_:)`: `POST /v2/vectordb/entities/search`
- `hybridSearch(_:_:)`: `POST /v2/vectordb/entities/hybrid_search`
- `get(_:_:)`: `POST /v2/vectordb/entities/get`

### `ZillizMilvusContracts.API.V2.Vectordb.FileResources`

- `add(_:)`: `POST /v2/vectordb/file_resources/add`
- `list(_:)`: `POST /v2/vectordb/file_resources/list`
- `remove(_:)`: `POST /v2/vectordb/file_resources/remove`

### `ZillizMilvusContracts.API.V2.Vectordb.Indexes`

- `create(_:)`: `POST /v2/vectordb/indexes/create`
- `describe(_:)`: `POST /v2/vectordb/indexes/describe`
- `alterProperties(_:)`: `POST /v2/vectordb/indexes/alter_properties`
- `dropProperties(_:)`: `POST /v2/vectordb/indexes/drop_properties`
- `drop(_:)`: `POST /v2/vectordb/indexes/drop`
- `list(_:)`: `POST /v2/vectordb/indexes/list`

### `ZillizMilvusContracts.API.V2.Vectordb.Jobs.ExternalCollection`

- `refresh(_:)`: `POST /v2/vectordb/jobs/external_collection/refresh`
- `describe(_:)`: `POST /v2/vectordb/jobs/external_collection/describe`
- `list(_:)`: `POST /v2/vectordb/jobs/external_collection/list`

### `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Import`

- `create(_:_:)`: `POST /v2/vectordb/jobs/import/create`
- `list(_:)`: `POST /v2/vectordb/jobs/import/list`
- `getProgress(_:)`: `POST /v2/vectordb/jobs/import/get_progress`
- `describe(_:)`: `POST /v2/vectordb/jobs/import/describe`
- `abort(_:)`: `POST /v2/vectordb/jobs/import/abort`
- `commit(_:)`: `POST /v2/vectordb/jobs/import/commit`

### `ZillizMilvusContracts.API.V2.Vectordb.Jobs.Snapshot`

- `describe(_:)`: `POST /v2/vectordb/jobs/snapshot/describe`
- `export(_:)`: `POST /v2/vectordb/jobs/snapshot/export`
- `list(_:)`: `POST /v2/vectordb/jobs/snapshot/list`
- `restoreExternal(_:)`: `POST /v2/vectordb/jobs/snapshot/restore_external`

### `ZillizMilvusContracts.API.V2.Vectordb.Partitions`

- `list(_:)`: `POST /v2/vectordb/partitions/list`
- `create(_:)`: `POST /v2/vectordb/partitions/create`
- `load(_:)`: `POST /v2/vectordb/partitions/load`
- `release(_:)`: `POST /v2/vectordb/partitions/release`
- `has(_:)`: `POST /v2/vectordb/partitions/has`
- `getStats(_:)`: `POST /v2/vectordb/partitions/get_stats`
- `drop(_:)`: `POST /v2/vectordb/partitions/drop`

### `ZillizMilvusContracts.API.V2.Vectordb.PrivilegeGroups`

- `create(_:)`: `POST /v2/vectordb/privilege_groups/create`
- `drop(_:)`: `POST /v2/vectordb/privilege_groups/drop`
- `list(_:)`: `POST /v2/vectordb/privilege_groups/list`
- `addPrivilegesToGroup(_:)`: `POST /v2/vectordb/privilege_groups/add_privileges_to_group`
- `removePrivilegesFromGroup(_:)`: `POST /v2/vectordb/privilege_groups/remove_privileges_from_group`

### `ZillizMilvusContracts.API.V2.Vectordb.ResourceGroups`

- `create(_:)`: `POST /v2/vectordb/resource_groups/create`
- `alter(_:)`: `POST /v2/vectordb/resource_groups/alter`
- `describe(_:)`: `POST /v2/vectordb/resource_groups/describe`
- `list(_:)`: `POST /v2/vectordb/resource_groups/list`
- `drop(_:)`: `POST /v2/vectordb/resource_groups/drop`
- `transferReplica(_:)`: `POST /v2/vectordb/resource_groups/transfer_replica`

### `ZillizMilvusContracts.API.V2.Vectordb.Roles`

- `list(_:)`: `POST /v2/vectordb/roles/list`
- `describe(_:)`: `POST /v2/vectordb/roles/describe`
- `create(_:)`: `POST /v2/vectordb/roles/create`
- `grantPrivilege(_:)`: `POST /v2/vectordb/roles/grant_privilege`
- `revokePrivilege(_:)`: `POST /v2/vectordb/roles/revoke_privilege`
- `drop(_:)`: `POST /v2/vectordb/roles/drop`
- `grantPrivilegeV2(_:)`: `POST /v2/vectordb/roles/grant_privilege_v2`
- `revokePrivilegeV2(_:)`: `POST /v2/vectordb/roles/revoke_privilege_v2`
- `alter(_:)`: `POST /v2/vectordb/roles/alter`

### `ZillizMilvusContracts.API.V2.Vectordb.Users`

- `create(_:)`: `POST /v2/vectordb/users/create`
- `describe(_:)`: `POST /v2/vectordb/users/describe`
- `list(_:)`: `POST /v2/vectordb/users/list`
- `drop(_:)`: `POST /v2/vectordb/users/drop`
- `updatePassword(_:)`: `POST /v2/vectordb/users/update_password`
- `grantRole(_:)`: `POST /v2/vectordb/users/grant_role`
- `revokeRole(_:)`: `POST /v2/vectordb/users/revoke_role`

## Laws

- `Zilliz.Milvus.API.Laws.reads(_:)`

## Left out

- What the server answers and the description does not state: `entities/advanced_search`, `entities/execute_dql`, `entities/explain_dql`, the seven `snapshots/` calls, `jobs/snapshot/export/describe`, `quotacenter/describe`, `requests/running/list` and `cancel`, and `segments/describe`, all below `/v2/vectordb`. The REST routes of the management port are not Milvus's public API either.
- The cloud service of Zilliz: its clusters, projects, backups, volumes and the import forms that take them.
- Milvus states no stream, and no call is streamed.

## Notice

The description files in `Tests/Fixtures` are Milvus's own, 112 operations, copied unchanged from [milvus-io/web-content](https://github.com/milvus-io/web-content/tree/d6f79ec9e5d953477605f20f1667cf9ab176469f/scripts/apifox-docs/meta/openapi). They keep their own licence, the Apache License 2.0 in `Tests/Fixtures/LICENSE`; the licences of this package cover only what we add. This package is independent of Zilliz and Milvus, which neither make nor endorse it.
