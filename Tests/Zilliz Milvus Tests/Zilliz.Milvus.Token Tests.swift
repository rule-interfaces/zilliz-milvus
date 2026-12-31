import Testing
import Zilliz_Milvus

@Suite struct `Zilliz.Milvus.Token Tests` {}

extension `Zilliz.Milvus.Token Tests` {
    @Test
    func `a token is read from its text and written as it`() {
        let text = Swift::String("root:Milvus")

        #expect(Zilliz.Milvus.Token(text).description == text)
    }
}
