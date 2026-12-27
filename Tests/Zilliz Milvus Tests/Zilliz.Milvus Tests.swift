#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Synchronization
    import Testing
    import Zilliz_Milvus
    import Zilliz_Milvus_HTTP_Client

    @Suite struct `Zilliz.Milvus Tests` {}

    extension `Zilliz.Milvus Tests` {
        private static func sent(token: Zilliz.Milvus.Token?) async throws -> HTTP.Router.Request {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: #"{"code":0,"data":["quick_setup"]}"#.utf8.map(Byte.init(bitPattern:)))
            }
            let client = try Zilliz.Milvus.client(at: IETF.RFC.`3986`.URI("http://localhost:19530"), token: token, over: network)
            _ = try await Zilliz.Milvus.Path(Zilliz.Milvus.API(over: client)).v2.vectordb.collections.list(dbName: "default")
            return try #require(asked.withLock { $0.first })
        }

        @Test
        func `the client sends a whole request to the server, with the token`() async throws {
            let request = try await Self.sent(token: "root:Milvus")

            #expect(request.method == .post)
            #expect(request.target.reference == "http://localhost:19530/v2/vectordb/collections/list")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer root:Milvus"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == #"{"dbName":"default"}"#)
        }

        @Test
        func `without a token no authorization is sent`() async throws {
            let request = try await Self.sent(token: nil)

            #expect(request.headers[.authorization].isEmpty)
        }
    }
#endif
