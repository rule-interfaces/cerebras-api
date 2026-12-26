import Coder_Macros
public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HuggingFaceModel: Hashable, Sendable, JSON.Coded {
        public var contextLength: Int64
        public var created: Int64
        public var id: String
        @Absent(Cerebras.HuggingFaceModel.Object.model)
        public let object: Cerebras.HuggingFaceModel.Object
        public var ownedBy: String
        public var pricing: Cerebras.HuggingFacePricing
        public var capabilities: Cerebras.HuggingFaceCapabilities?
        public var huggingFaceId: String?

        public init(
            contextLength: Int64,
            created: Int64,
            id: String,
            ownedBy: String,
            pricing: Cerebras.HuggingFacePricing,
            capabilities: Cerebras.HuggingFaceCapabilities? = nil,
            huggingFaceId: String? = nil
        ) {
            self.contextLength = contextLength
            self.created = created
            self.id = id
            self.ownedBy = ownedBy
            self.pricing = pricing
            self.capabilities = capabilities
            self.huggingFaceId = huggingFaceId
            self.object = .model
        }

        private init(
            contextLength: Int64,
            created: Int64,
            id: String,
            object: Cerebras.HuggingFaceModel.Object,
            ownedBy: String,
            pricing: Cerebras.HuggingFacePricing,
            capabilities: Cerebras.HuggingFaceCapabilities?,
            huggingFaceId: String?
        ) {
            self.contextLength = contextLength
            self.created = created
            self.id = id
            self.object = object
            self.ownedBy = ownedBy
            self.pricing = pricing
            self.capabilities = capabilities
            self.huggingFaceId = huggingFaceId
        }
    }
}

extension Cerebras.HuggingFaceModel.Object {
    public var description: String { rawValue }
}

extension Cerebras.HuggingFaceModel {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case model
    }
}
