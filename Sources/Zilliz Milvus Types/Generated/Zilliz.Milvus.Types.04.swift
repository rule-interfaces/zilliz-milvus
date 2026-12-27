public import JSON

extension Zilliz.Milvus {
    public enum CreateCollectionRequest: Hashable, Sendable, JSON.Coded {
        indirect case quickSetupCollection(Zilliz.Milvus.QuickSetupCollection)
        indirect case customSetupCollection(Zilliz.Milvus.CustomSetupCollection)
        indirect case externalSetupCollection(Zilliz.Milvus.ExternalSetupCollection)
        case other(JSON)
    }
}

extension Zilliz.Milvus.CreateCollectionRequest {
    public static var coder: Zilliz.Milvus.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Zilliz.Milvus.has(json, ["collectionName"]) {
                    do throws(JSON.Error) {
                        return .quickSetupCollection(try Zilliz.Milvus.QuickSetupCollection.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Zilliz.Milvus.has(json, ["collectionName"]) {
                    do throws(JSON.Error) {
                        return .customSetupCollection(try Zilliz.Milvus.CustomSetupCollection.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Zilliz.Milvus.has(json, ["collectionName"]) { return .externalSetupCollection(try Zilliz.Milvus.ExternalSetupCollection.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .quickSetupCollection(let value): try Zilliz.Milvus.QuickSetupCollection.coder.json(value)
                case .customSetupCollection(let value): try Zilliz.Milvus.CustomSetupCollection.coder.json(value)
                case .externalSetupCollection(let value): try Zilliz.Milvus.ExternalSetupCollection.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
