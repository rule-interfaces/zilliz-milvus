public import Form
public import JSON

extension Zilliz.Milvus {
    public static func has(_ json: JSON, _ keys: [String]) -> Bool {
        let present = Set((json.object ?? []).map(\.key))
        return keys.allSatisfy(present.contains)
    }
}

extension Zilliz.Milvus {
    public struct Alternatives<Output>: Sendable {
        let read: @Sendable (JSON) throws(JSON.Error) -> Output
        let write: @Sendable (Output) throws(JSON.Error) -> JSON

        public init(
            read: @escaping @Sendable (JSON) throws(JSON.Error) -> Output,
            write: @escaping @Sendable (Output) throws(JSON.Error) -> JSON
        ) {
            self.read = read
            self.write = write
        }
    }
}

extension Zilliz.Milvus.Alternatives: JSON.Coding {
    public typealias Input = JSON.Span.Stream
    public typealias Buffer = [UInt8]
    public typealias Failure = JSON.Error

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> Output { try read(try JSON.coder.parse(&input)) }

    public func serialize(_ output: borrowing Output, into buffer: inout [UInt8]) throws(JSON.Error) {
        JSON.Encode.encode(try write(copy output).value, into: &buffer)
    }
}

extension Zilliz.Milvus {
    public enum Change<Value: Hashable & Sendable>: Hashable, Sendable {
        case removed
        case set(Value)
    }
}

extension Zilliz.Milvus.Change: Form.Coded where Value: Form.Coded {
    public struct Fields: Form.Coding, Hashable, Sendable {
        public init() {}
    }

    public static var fields: Fields { Fields() }
}

extension Zilliz.Milvus.Change.Fields {
    public typealias Input = Form.Node
    public typealias Output = Zilliz.Milvus.Change<Value>
    public typealias Buffer = Form.Node
    public typealias Failure = Form.Error

    public var shape: Form.Shape {
        var trail = Form.Shape.Trail()
        return shape(in: &trail)
    }

    public func shape(in trail: inout Form.Shape.Trail) -> Form.Shape { .removable(Value.fields.shape(in: &trail)) }

    public func parse(_ input: inout Form.Node) throws(Form.Error) -> Zilliz.Milvus.Change<Value> {
        input == .value("") ? .removed : .set(try Value.fields.parse(&input))
    }

    public func serialize(_ output: borrowing Zilliz.Milvus.Change<Value>, into buffer: inout Form.Node) throws(Form.Error) {
        switch copy output {
        case .removed: buffer = .value("")
        case .set(let value): try Value.fields.serialize(value, into: &buffer)
        }
    }
}

extension Zilliz.Milvus {
    // TRACKING: rule-codes/toolchain-issues#148. Swift 6.4.x crashes on a generic enum with an indirect case in a consumed input.
    public struct Indirect<Value: Hashable & Sendable & JSON.Coded>: Hashable, Sendable, JSON.Coded {
        private var storage: [Value]

        public init(_ value: Value) { storage = [value] }
    }
}

extension Zilliz.Milvus.Indirect {
    public var value: Value {
        get { storage[0] }
        set { storage[0] = newValue }
    }
}

extension Zilliz.Milvus.Indirect {
    public struct Codec: JSON.Coding, Hashable, Sendable {
        public init() {}
    }

    public static var coder: Codec { Codec() }
}

extension Zilliz.Milvus.Indirect.Codec {
    public typealias Input = JSON.Span.Stream
    public typealias Output = Zilliz.Milvus.Indirect<Value>
    public typealias Buffer = [UInt8]
    public typealias Failure = JSON.Error

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> Zilliz.Milvus.Indirect<Value> { .init(try Value.coder.parse(&input)) }

    public func serialize(_ output: borrowing Zilliz.Milvus.Indirect<Value>, into buffer: inout [UInt8]) throws(JSON.Error) {
        try Value.coder.serialize(output.value, into: &buffer)
    }
}
