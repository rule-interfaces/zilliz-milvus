#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_9110
    public import Zilliz_Milvus

    extension Zilliz.Milvus {
        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            token: Zilliz.Milvus.Token? = nil,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let addressed = client.origin(origin)
            guard let token else { return addressed }
            return addressed.header(IETF.RFC.`9110`.Field(name: .authorization, value: try .init("Bearer \(token.description)")))
        }
    }
#endif
