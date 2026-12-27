import Coder_Macros
public import JSON
public import JSON_Macros
public import Zilliz

extension Zilliz.Milvus.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var code: Zilliz.Milvus.Failure.Code?
        public var message: String?

        public init(code: Zilliz.Milvus.Failure.Code? = nil, message: String? = nil) {
            self.code = code
            self.message = message
        }
    }
}

extension Zilliz.Milvus.Failure.Explanation {
    public var isRefusal: Bool {
        guard let code, code != 0 else { return false }
        return code != 200 || message != nil
    }
}
