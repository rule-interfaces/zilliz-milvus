# Notice

The files `02-collection-operations.json` to `14-privilege-group-operations-v2.json`, `37-file-resource-operations-v2.json`
and `38-snapshot-operations-v2.json` in this folder are Milvus's description of its REST API, copied from
https://github.com/milvus-io/web-content at commit `d6f79ec9e5d953477605f20f1667cf9ab176469f` (committed 25 December
2026), where they stand in `scripts/apifox-docs/meta/openapi`. They were first copied on 27 December 2026. The weekly update (`.github/workflows/update.yml`)
copies them again, by the addresses in `source.json`; a file Milvus adds is not taken by itself. That repository is
licensed under the Apache License 2.0, the text of which is in `LICENSE`, unchanged from that commit; the repository has
no notice file, and the files state nothing else.

The files were not changed by us. They are newer than
`API_Reference/milvus-restful/v2.4.x/openapi.json` of the same repository, which holds 45 operations. The other files of
that folder describe the cloud service of Zilliz, not Milvus, and were not taken.

## Corrections

The generator reads the description with the corrections of `profile.json`. They follow the server's own code at
https://github.com/milvus-io/milvus, commit `5cfc222da730fa1651617d434b58e7406a5bded6`, in
`internal/distributed/proxy/httpserver` unless another folder is named.

| Correction | Source |
|---|---|
| every call may refuse with status 200 and a `code` in the body, so a success reply is the success alone | `handler_v2.go`, `handler_v1.go`, `pkg/util/merr` |
| `data` of a search is a vector, a text or a sparse vector | `handler_v2.go`, `utils.go` |
| `clusterId` of the search, query and get calls is gone: only the cloud service takes it | `request_v2.go` |
| the import calls create, list and describe take the forms of the server, not those of the cloud service | `request_v2.go` |
| `databases/list`, `resource_groups/list` and `file_resources/list` take an empty body | `request_v2.go` |
| a schema of the type `any` states no type | `request_v2.go` |
| markup of the documentation site is gone from the values of `consistencyLevel` | `handler_v2.go` |

The rest of the corrections state no difference from the server: references into the inside of a schema are written
out, and `x-place` with `operations` names each call after its action, as `collections.list()`.
