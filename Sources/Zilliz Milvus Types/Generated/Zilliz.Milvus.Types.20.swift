import Coder_Macros
public import JSON
public import JSON_Macros

extension Zilliz.Milvus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomCollectionParams: Hashable, Sendable, JSON.Coded {
        @Named("shardsNum")
        public var shardsNum: Int64?
        @Named("consistencyLevel")
        public var consistencyLevel: Zilliz.Milvus.CustomCollectionParams.ConsistencyLevel?
        @Named("partitionsNum")
        public var partitionsNum: Int64?
        @Named("ttlSeconds")
        public var ttlSeconds: Int64?
        @Named("partitionKeyIsolation")
        public var partitionKeyIsolation: Bool?
        @Named("mmap.enabled")
        public var mmapEnabled: Bool?
        @Named("ttlField")
        public var ttlField: String?
        @Named("warmup.scalarField")
        public var warmupScalarField: Bool?
        @Named("warmup.scalarIndex")
        public var warmupScalarIndex: Bool?
        @Named("warmup.vectorField")
        public var warmupVectorField: Bool?
        @Named("warmup.vectorIndex")
        public var warmupVectorIndex: Bool?

        public init(
            shardsNum: Int64? = nil,
            consistencyLevel: Zilliz.Milvus.CustomCollectionParams.ConsistencyLevel? = nil,
            partitionsNum: Int64? = nil,
            ttlSeconds: Int64? = nil,
            partitionKeyIsolation: Bool? = nil,
            mmapEnabled: Bool? = nil,
            ttlField: String? = nil,
            warmupScalarField: Bool? = nil,
            warmupScalarIndex: Bool? = nil,
            warmupVectorField: Bool? = nil,
            warmupVectorIndex: Bool? = nil
        ) {
            self.shardsNum = shardsNum
            self.consistencyLevel = consistencyLevel
            self.partitionsNum = partitionsNum
            self.ttlSeconds = ttlSeconds
            self.partitionKeyIsolation = partitionKeyIsolation
            self.mmapEnabled = mmapEnabled
            self.ttlField = ttlField
            self.warmupScalarField = warmupScalarField
            self.warmupScalarIndex = warmupScalarIndex
            self.warmupVectorField = warmupVectorField
            self.warmupVectorIndex = warmupVectorIndex
        }
    }
}

extension Zilliz.Milvus.CustomCollectionParams.ConsistencyLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Strong": .strong
            case "Eventually": .eventually
            case "Session": .session
            case "Bounded": .bounded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .strong: "Strong"
        case .eventually: "Eventually"
        case .session: "Session"
        case .bounded: "Bounded"
        case .other(let value): value
        }
    }
}

extension Zilliz.Milvus.CustomCollectionParams {
    public enum ConsistencyLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strong
        case eventually
        case session
        case bounded
        case other(String)
    }
}
