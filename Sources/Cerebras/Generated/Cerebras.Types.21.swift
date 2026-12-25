public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelMetadataList: Hashable, Sendable, JSON.Coded {
        public var data: [Cerebras.ModelMetadata]
        public var object: String?

        public init(data: [Cerebras.ModelMetadata], object: String? = nil) {
            self.data = data
            self.object = object
        }
    }
}
