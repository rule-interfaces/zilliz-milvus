#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Form
    import Testing
    import Zilliz_Milvus_Types

    extension Allocations {
        @Test
        func `Shape of a removable field`() {
            let fields = Zilliz.Milvus.Change<Swift.String>.fields
            Self.record("Zilliz.Milvus.Change.Fields.shape", expected: 6) {
                Benchmark.consume(fields.shape)
            }
            Self.record("Zilliz.Milvus.Change.Fields.shape(in:)", expected: 5) {
                var trail = Form.Shape.Trail()
                Benchmark.consume(fields.shape(in: &trail))
            }
        }

        @Test
        func `A boxed value`() {
            let value = "quick_setup"
            Self.record("Zilliz.Milvus.Indirect.init(_:)", expected: 1) {
                Benchmark.consume(Zilliz.Milvus.Indirect(value))
            }
        }
    }
#endif
