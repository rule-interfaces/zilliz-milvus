public import IETF_RFC_9110
public import Zilliz

extension Zilliz.Milvus {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(IETF.RFC.`9110`.Status, code: Code?, reason: String?)
        case unreachable
        case unreadable
    }
}
