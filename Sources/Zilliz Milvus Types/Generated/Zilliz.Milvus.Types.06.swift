import Coder_Macros
public import JSON
public import JSON_Macros

extension Zilliz.Milvus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectionAlterProperties: Hashable, Sendable, JSON.Coded {
        @Named("collection.ttl.seconds")
        public var collectionTtlSeconds: Int64?
        @Named("collection.autocompaction.enabled")
        public var collectionAutocompactionEnabled: Bool?
        @Named("collection.description")
        public var collectionDescription: String?
        @Named("collection.on.truncating")
        public var collectionOnTruncating: Bool?
        @Named("collection.function.allowInsertNonBM25FunctionOutputs")
        public var collectionFunctionAllowInsertNonBm25FunctionOutputs: Bool?
        @Named("collection.insertRate.max.mb")
        public var collectionInsertRateMaxMb: Double?
        @Named("collection.insertRate.min.mb")
        public var collectionInsertRateMinMb: Double?
        @Named("collection.deleteRate.max.mb")
        public var collectionDeleteRateMaxMb: Double?
        @Named("collection.deleteRate.min.mb")
        public var collectionDeleteRateMinMb: Double?
        @Named("collection.bulkLoadRate.max.mb")
        public var collectionBulkLoadRateMaxMb: Double?
        @Named("collection.bulkLoadRate.min.mb")
        public var collectionBulkLoadRateMinMb: Double?
        @Named("collection.queryRate.max.qps")
        public var collectionQueryRateMaxQps: Double?
        @Named("collection.queryRate.min.qps")
        public var collectionQueryRateMinQps: Double?
        @Named("collection.searchRate.max.vps")
        public var collectionSearchRateMaxVps: Double?
        @Named("collection.searchRate.min.vps")
        public var collectionSearchRateMinVps: Double?
        @Named("collection.diskProtection.diskQuota.mb")
        public var collectionDiskProtectionDiskQuotaMb: Double?
        @Named("collection.replica.number")
        public var collectionReplicaNumber: Int64?
        @Named("collection.resource_groups")
        public var collectionResourceGroups: String?
        @Named("mmap.enabled")
        public var mmapEnabled: Bool?
        @Named("partitionkey.isolation")
        public var partitionkeyIsolation: Bool?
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
            collectionTtlSeconds: Int64? = nil,
            collectionAutocompactionEnabled: Bool? = nil,
            collectionDescription: String? = nil,
            collectionOnTruncating: Bool? = nil,
            collectionFunctionAllowInsertNonBm25FunctionOutputs: Bool? = nil,
            collectionInsertRateMaxMb: Double? = nil,
            collectionInsertRateMinMb: Double? = nil,
            collectionDeleteRateMaxMb: Double? = nil,
            collectionDeleteRateMinMb: Double? = nil,
            collectionBulkLoadRateMaxMb: Double? = nil,
            collectionBulkLoadRateMinMb: Double? = nil,
            collectionQueryRateMaxQps: Double? = nil,
            collectionQueryRateMinQps: Double? = nil,
            collectionSearchRateMaxVps: Double? = nil,
            collectionSearchRateMinVps: Double? = nil,
            collectionDiskProtectionDiskQuotaMb: Double? = nil,
            collectionReplicaNumber: Int64? = nil,
            collectionResourceGroups: String? = nil,
            mmapEnabled: Bool? = nil,
            partitionkeyIsolation: Bool? = nil,
            ttlField: String? = nil,
            warmupScalarField: Bool? = nil,
            warmupScalarIndex: Bool? = nil,
            warmupVectorField: Bool? = nil,
            warmupVectorIndex: Bool? = nil
        ) {
            self.collectionTtlSeconds = collectionTtlSeconds
            self.collectionAutocompactionEnabled = collectionAutocompactionEnabled
            self.collectionDescription = collectionDescription
            self.collectionOnTruncating = collectionOnTruncating
            self.collectionFunctionAllowInsertNonBm25FunctionOutputs = collectionFunctionAllowInsertNonBm25FunctionOutputs
            self.collectionInsertRateMaxMb = collectionInsertRateMaxMb
            self.collectionInsertRateMinMb = collectionInsertRateMinMb
            self.collectionDeleteRateMaxMb = collectionDeleteRateMaxMb
            self.collectionDeleteRateMinMb = collectionDeleteRateMinMb
            self.collectionBulkLoadRateMaxMb = collectionBulkLoadRateMaxMb
            self.collectionBulkLoadRateMinMb = collectionBulkLoadRateMinMb
            self.collectionQueryRateMaxQps = collectionQueryRateMaxQps
            self.collectionQueryRateMinQps = collectionQueryRateMinQps
            self.collectionSearchRateMaxVps = collectionSearchRateMaxVps
            self.collectionSearchRateMinVps = collectionSearchRateMinVps
            self.collectionDiskProtectionDiskQuotaMb = collectionDiskProtectionDiskQuotaMb
            self.collectionReplicaNumber = collectionReplicaNumber
            self.collectionResourceGroups = collectionResourceGroups
            self.mmapEnabled = mmapEnabled
            self.partitionkeyIsolation = partitionkeyIsolation
            self.ttlField = ttlField
            self.warmupScalarField = warmupScalarField
            self.warmupScalarIndex = warmupScalarIndex
            self.warmupVectorField = warmupVectorField
            self.warmupVectorIndex = warmupVectorIndex
        }
    }
}
