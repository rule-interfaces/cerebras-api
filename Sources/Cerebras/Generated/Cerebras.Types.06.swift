public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HuggingFaceModel: Hashable, Sendable, JSON.Coded {
        public var contextLength: Int64
        public var created: Int64
        public var id: String
        public var ownedBy: String
        public var pricing: Cerebras.HuggingFacePricing
        public var capabilities: Cerebras.HuggingFaceCapabilities?
        public var huggingFaceId: String?
        public var object: String?

        public init(
            contextLength: Int64,
            created: Int64,
            id: String,
            ownedBy: String,
            pricing: Cerebras.HuggingFacePricing,
            capabilities: Cerebras.HuggingFaceCapabilities? = nil,
            huggingFaceId: String? = nil,
            object: String? = nil
        ) {
            self.contextLength = contextLength
            self.created = created
            self.id = id
            self.ownedBy = ownedBy
            self.pricing = pricing
            self.capabilities = capabilities
            self.huggingFaceId = huggingFaceId
            self.object = object
        }
    }
}
