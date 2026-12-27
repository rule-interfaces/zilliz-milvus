import Coder_Macros
public import JSON
public import JSON_Macros

extension Zilliz.Milvus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuickCollectionParams: Hashable, Sendable, JSON.Coded {
        public var maxLength: Int64?
        @Named("enableDynamicField")
        public var enableDynamicField: Bool?
        @Named("shardsNum")
        public var shardsNum: Int64?
        @Named("consistencyLevel")
        public var consistencyLevel: Zilliz.Milvus.QuickCollectionParams.ConsistencyLevel?
        @Named("ttlSeconds")
        public var ttlSeconds: Int64?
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
            maxLength: Int64? = nil,
            enableDynamicField: Bool? = nil,
            shardsNum: Int64? = nil,
            consistencyLevel: Zilliz.Milvus.QuickCollectionParams.ConsistencyLevel? = nil,
            ttlSeconds: Int64? = nil,
            mmapEnabled: Bool? = nil,
            ttlField: String? = nil,
            warmupScalarField: Bool? = nil,
            warmupScalarIndex: Bool? = nil,
            warmupVectorField: Bool? = nil,
            warmupVectorIndex: Bool? = nil
        ) {
            self.maxLength = maxLength
            self.enableDynamicField = enableDynamicField
            self.shardsNum = shardsNum
            self.consistencyLevel = consistencyLevel
            self.ttlSeconds = ttlSeconds
            self.mmapEnabled = mmapEnabled
            self.ttlField = ttlField
            self.warmupScalarField = warmupScalarField
            self.warmupScalarIndex = warmupScalarIndex
            self.warmupVectorField = warmupVectorField
            self.warmupVectorIndex = warmupVectorIndex
        }
    }
}

extension Zilliz.Milvus.QuickCollectionParams.ConsistencyLevel {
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

extension Zilliz.Milvus.QuickCollectionParams {
    public enum ConsistencyLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strong
        case eventually
        case session
        case bounded
        case other(String)
    }
}
