public import JSON

extension Zilliz.Milvus {
    public enum DescribeCollectionResponse: Hashable, Sendable, JSON.Coded {
        indirect case describeCollectionSuccessResponse(Zilliz.Milvus.DescribeCollectionSuccessResponse)
        indirect case errorResponse(Zilliz.Milvus.ErrorResponse)
        case other(JSON)
    }
}

extension Zilliz.Milvus.DescribeCollectionResponse {
    public static var coder: Zilliz.Milvus.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .describeCollectionSuccessResponse(try Zilliz.Milvus.DescribeCollectionSuccessResponse.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .errorResponse(try Zilliz.Milvus.ErrorResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .describeCollectionSuccessResponse(let value): try Zilliz.Milvus.DescribeCollectionSuccessResponse.coder.json(value)
                case .errorResponse(let value): try Zilliz.Milvus.ErrorResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
