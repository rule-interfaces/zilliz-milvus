import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON
public import Zilliz

extension Zilliz.Milvus.Failure {
    @frozen public struct Refusal: Sendable {
        public let withinSuccess: Bool

        public init(withinSuccess: Bool = false) {
            self.withinSuccess = withinSuccess
        }
    }
}

extension Zilliz.Milvus.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Zilliz.Milvus.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Zilliz.Milvus.Failure {
        let failed = input.status.isClientError || input.status.isServerError
        guard failed || (withinSuccess && input.status.isSuccessful) else { throw .mismatch }
        var explanation: Zilliz.Milvus.Failure.Explanation?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try Zilliz.Milvus.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = nil
            }
        }
        if !failed, explanation?.isRefusal != true { throw .mismatch }
        input.content = nil
        return .refused(input.status, code: explanation?.code, reason: explanation?.message)
    }

    public func serialize(_ output: Zilliz.Milvus.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let code, let reason) = output else { throw .unprintable }
        buffer.status = status
        guard code != nil || reason != nil else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Zilliz.Milvus.Failure.Explanation.coder.serialize(Zilliz.Milvus.Failure.Explanation(code: code, message: reason), into: &text)
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension Zilliz.Milvus.Failure.Refusal: Swift.Equatable {}
extension Zilliz.Milvus.Failure.Refusal: Swift.Hashable {}
