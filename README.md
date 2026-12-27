# zilliz-milvus

An unofficial interface for the Zilliz API. Not affiliated with Zilliz.

Use this package when a program stores and searches vectors in Milvus over its REST API.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/zilliz-milvus", branch: "main")`
- `.product(name: "Zilliz Milvus", package: "zilliz-milvus")`
- `.product(name: "Zilliz Milvus HTTP Client", package: "zilliz-milvus")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Zilliz Milvus Test Support", package: "zilliz-milvus")`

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

The generated code follows Milvus's server where the description differs from it: a call may refuse with status 200, which is thrown as `Zilliz.Milvus.Failure.refused`; the data of a search may be a vector, a text or a sparse vector; and the other corrections in `Tests/Fixtures/profile.json`. A token is sent as it is, also `root:Milvus`. `swift run --traits Generator "Zilliz Milvus Generator" generate --description Tests/Fixtures/02-collection-operations.json` writes the code again, and `coverage` in the place of `generate` lists what is missing.
