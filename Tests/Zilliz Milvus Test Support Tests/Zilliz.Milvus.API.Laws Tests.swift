import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Testing
import Zilliz_Milvus
import Zilliz_Milvus_Test_Support

@Suite struct `Zilliz.Milvus.API.Laws Tests` {}

extension `Zilliz.Milvus.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Zilliz.Milvus.API.Call = .v2(.vectordb(.databases(.list(.init()))))
        let api = Zilliz.Milvus.API(sending: { request in
            guard request.target.reference == "/v2/vectordb/databases/list" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: #"{"code":0,"data":["default"]}"#.utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Zilliz.Milvus.API.router.request(for: call).target.reference == "/v2/vectordb/databases/list")
        #expect(try Zilliz.Milvus.API.Laws.reads(call))
        #expect(try await Zilliz.Milvus.Path(api).v2.vectordb.databases.list().data == ["default"])
    }
}
