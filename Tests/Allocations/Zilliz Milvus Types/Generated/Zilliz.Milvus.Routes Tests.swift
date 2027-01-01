#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Form
    import JSON
    import Testing
    import Zilliz_Milvus_Types

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("Zilliz.Milvus.Change.Fields.shape", expected: 2) { Benchmark.consume(Zilliz.Milvus.Change<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Zilliz.Milvus.Change.Fields.shape(in:)", expected: 2) { Benchmark.consume(Zilliz.Milvus.Change<Swift.Int64>.fields.shape(in: &trail)) }
            }
            do {
                let bytes = [Byte](utf8: "1")
                let coder = Zilliz.Milvus.Alternatives<Swift.Int64>(read: { _ in 1 }, write: { _ in JSON.null })
                Self.record("Zilliz.Milvus.Alternatives.parse(_:)", expected: 0) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try coder.parse(&events)) } catch {}
                }
            }
            do {
                let coder = Zilliz.Milvus.Alternatives<Swift.Int64>(read: { _ in 1 }, write: { _ in JSON.null })
                let value = Swift.Int64(1)
                var buffer = Zilliz.Milvus.Alternatives<Swift.Int64>.Buffer()
                buffer.reserveCapacity(64)
                Self.record("Zilliz.Milvus.Alternatives.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try coder.serialize(value, into: &buffer)) } catch {} }
            }
            Self.record("Zilliz.Milvus.Indirect.init(_:)", expected: 1) { Benchmark.consume(Zilliz.Milvus.Indirect<Swift.Int64>(1)) }
            do {
                let bytes = [Byte](utf8: "1")
                Self.record("Zilliz.Milvus.Indirect.Codec.parse(_:)", expected: 1) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try Zilliz.Milvus.Indirect<Swift.Int64>.coder.parse(&events)) } catch {}
                }
            }
            do {
                let coder = Zilliz.Milvus.Indirect<Swift.Int64>.coder
                let value = Zilliz.Milvus.Indirect<Swift.Int64>(1)
                var buffer = Zilliz.Milvus.Indirect<Swift.Int64>.Codec.Buffer()
                buffer.reserveCapacity(64)
                Self.record("Zilliz.Milvus.Indirect.Codec.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try coder.serialize(value, into: &buffer)) } catch {} }
            }
        }
    }
#endif
