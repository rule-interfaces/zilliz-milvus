#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Testing
    import Zilliz_Milvus
    import Zilliz_Milvus_HTTP_Client

    extension Allocations {
        @Test
        func `Client with a token`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let origin = IETF.RFC.`3986`.URI(unchecked: "http://localhost:19530")
            let token: Zilliz.Milvus.Token = "root:Milvus"
            Self.record("Zilliz.Milvus.client(at:token:over:)", expected: 15) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Zilliz.Milvus.client(at: origin, token: token, over: network))
                } catch {}
            }
        }
    }
#endif
