public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenRouterModel: Hashable, Sendable, JSON.Coded {
        public var contextLength: Int64
        public var created: Int64
        public var id: String
        public var maxOutputLength: Int64
        public var name: String
        public var pricing: Cerebras.OpenRouterPricing
        public var datacenters: [Cerebras.DatacenterLocation]?
        public var description: String?
        public var huggingFaceId: String?
        public var inputModalities: [String]?
        public var openrouter: Cerebras.OpenRouterInfo?
        public var outputModalities: [String]?
        public var quantization: String?
        public var supportedFeatures: [String]?
        public var supportedSamplingParameters: [String]?

        public init(
            contextLength: Int64,
            created: Int64,
            id: String,
            maxOutputLength: Int64,
            name: String,
            pricing: Cerebras.OpenRouterPricing,
            datacenters: [Cerebras.DatacenterLocation]? = nil,
            description: String? = nil,
            huggingFaceId: String? = nil,
            inputModalities: [String]? = nil,
            openrouter: Cerebras.OpenRouterInfo? = nil,
            outputModalities: [String]? = nil,
            quantization: String? = nil,
            supportedFeatures: [String]? = nil,
            supportedSamplingParameters: [String]? = nil
        ) {
            self.contextLength = contextLength
            self.created = created
            self.id = id
            self.maxOutputLength = maxOutputLength
            self.name = name
            self.pricing = pricing
            self.datacenters = datacenters
            self.description = description
            self.huggingFaceId = huggingFaceId
            self.inputModalities = inputModalities
            self.openrouter = openrouter
            self.outputModalities = outputModalities
            self.quantization = quantization
            self.supportedFeatures = supportedFeatures
            self.supportedSamplingParameters = supportedSamplingParameters
        }
    }
}
