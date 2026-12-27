public import Zilliz_Milvus

extension Zilliz.Milvus.API {
    public enum Laws {}
}

extension Zilliz.Milvus.API.Laws {
    public static func reads(_ call: Zilliz.Milvus.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Zilliz.Milvus.API.router)
    }
}
