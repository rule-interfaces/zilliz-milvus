import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Testing
import Zilliz_Milvus
import Zilliz_Milvus_Test_Support

@Suite struct `Zilliz.Milvus.API Tests` {}

extension `Zilliz.Milvus.API Tests` {
    static func text(_ content: [Byte]?) -> Swift.String {
        Swift::String(decoding: (content ?? []).map(\.bitPattern), as: UTF8.self)
    }

    static func json(_ text: Swift.String) throws -> JSON {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try JSON.coder.parse(bytes.span)
    }

    static func members(_ json: JSON) -> [Swift.String: JSON] {
        Dictionary(uniqueKeysWithValues: (json.object ?? []).map { ($0.key, $0.value) })
    }

    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String) -> Zilliz.Milvus.Path {
        Zilliz.Milvus.Path(
            Zilliz.Milvus.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test
    func `the example of an insert is read and written back`() throws {
        let example = #"{"collectionName":"quick_setup","data":[{"id":0,"vector":[0.35,-0.6,0.18],"color":"pink_8682"}]}"#
        let request = try Zilliz.Milvus.API.V2.Vectordb.Entities.Request.Insert.coder.parse(json: Self.json(example))
        let call = Zilliz.Milvus.API.Call.v2(.vectordb(.entities(.insert(.init(request)))))
        let sent = try Zilliz.Milvus.API.router.request(for: call)

        #expect(sent.method == .post)
        #expect(sent.target.reference == "/v2/vectordb/entities/insert")
        #expect(try Self.members(Self.json(Self.text(sent.content))) == Self.members(Self.json(example)))
        #expect(try Zilliz.Milvus.API.Laws.reads(call))
    }

    @Test
    func `the example of a search is read and written back, and takes text too`() throws {
        let example = #"{"collectionName":"quick_setup","data":[[0.35,-0.6,0.18]],"annsField":"vector","limit":3,"outputFields":["color"]}"#
        let request = try Zilliz.Milvus.API.V2.Vectordb.Entities.Request.Search.coder.parse(json: Self.json(example))
        #expect(try Self.members(Zilliz.Milvus.API.V2.Vectordb.Entities.Request.Search.coder.json(request)) == Self.members(Self.json(example)))

        let words = #"{"collectionName":"quick_setup","data":["red apples"],"annsField":"sparse"}"#
        let text = try Zilliz.Milvus.API.V2.Vectordb.Entities.Request.Search.coder.parse(json: Self.json(words))
        #expect(text.data == [.text("red apples")])
    }

    @Test(arguments: [
        (#"{"code":100,"message":"collection not found"}"#, 100, "collection not found"),
        (#"{"code":200,"message":"partition not found"}"#, 200, "partition not found"),
    ])
    func `an error with status 200 is thrown`(body: Swift.String, code: Zilliz.Milvus.Failure.Code, reason: Swift.String) async {
        let milvus = Self.answering(.ok, body)

        await #expect(throws: Zilliz.Milvus.Failure.refused(.ok, code: code, reason: reason)) {
            _ = try await milvus.v2.vectordb.collections.list()
        }
    }

    @Test
    func `code 200 without a message is a success of version 1`() async throws {
        let milvus = Self.answering(.ok, #"{"code":200,"data":["quick_setup"]}"#)

        #expect(try await milvus.v1.vector.collections.list().data == ["quick_setup"])
    }

    @Test
    func `a refusal by status gives Milvus's code and words`() async {
        let milvus = Self.answering(.unauthorized, #"{"code":1800,"message":"user hasn't authenticated"}"#)

        await #expect(throws: Zilliz.Milvus.Failure.refused(.unauthorized, code: 1800, reason: "user hasn't authenticated")) {
            _ = try await milvus.v2.vectordb.databases.list()
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = Zilliz.Milvus.Failure.refused(.badRequest, code: 1100, reason: "invalid parameter")
        var response = HTTP.Router.Response(status: .ok)
        try Zilliz.Milvus.Failure.refusal.serialize(failure, into: &response)

        #expect(try Zilliz.Milvus.Failure.refusal.parse(&response) == failure)
    }
}
