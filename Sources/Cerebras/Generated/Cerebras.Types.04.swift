public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicModel: Hashable, Sendable, JSON.Coded {
        public var architecture: Cerebras.ModelArchitecture
        public var capabilities: Cerebras.ModelCapabilities
        public var created: Int64
        public var description: String
        public var id: String
        public var limits: Cerebras.ModelLimits
        public var name: String
        public var ownedBy: String
        public var pricing: Cerebras.ModelPricing
        public var supportedParameters: Cerebras.SupportedParameters
        public var datacenterLocations: [String]?
        public var deprecated: Bool?
        public var huggingFaceId: String?
        public var object: String?
        public var preview: Bool?
        public var quantization: String?

        public init(
            architecture: Cerebras.ModelArchitecture,
            capabilities: Cerebras.ModelCapabilities,
            created: Int64,
            description: String,
            id: String,
            limits: Cerebras.ModelLimits,
            name: String,
            ownedBy: String,
            pricing: Cerebras.ModelPricing,
            supportedParameters: Cerebras.SupportedParameters,
            datacenterLocations: [String]? = nil,
            deprecated: Bool? = nil,
            huggingFaceId: String? = nil,
            object: String? = nil,
            preview: Bool? = nil,
            quantization: String? = nil
        ) {
            self.architecture = architecture
            self.capabilities = capabilities
            self.created = created
            self.description = description
            self.id = id
            self.limits = limits
            self.name = name
            self.ownedBy = ownedBy
            self.pricing = pricing
            self.supportedParameters = supportedParameters
            self.datacenterLocations = datacenterLocations
            self.deprecated = deprecated
            self.huggingFaceId = huggingFaceId
            self.object = object
            self.preview = preview
            self.quantization = quantization
        }
    }
}
