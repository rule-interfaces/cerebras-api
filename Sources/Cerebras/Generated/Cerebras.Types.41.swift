public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatChunkResponse: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var id: String
        public var model: String
        public var object: String
        public var systemFingerprint: String
        public var choices: [Cerebras.ChatChunkChoice]?
        public var serviceTier: String?
        public var timeInfo: Cerebras.TimeInfo?
        public var usage: Cerebras.Usage?

        public init(
            created: Int64,
            id: String,
            model: String,
            object: String,
            systemFingerprint: String,
            choices: [Cerebras.ChatChunkChoice]? = nil,
            serviceTier: String? = nil,
            timeInfo: Cerebras.TimeInfo? = nil,
            usage: Cerebras.Usage? = nil
        ) {
            self.created = created
            self.id = id
            self.model = model
            self.object = object
            self.systemFingerprint = systemFingerprint
            self.choices = choices
            self.serviceTier = serviceTier
            self.timeInfo = timeInfo
            self.usage = usage
        }
    }
}
