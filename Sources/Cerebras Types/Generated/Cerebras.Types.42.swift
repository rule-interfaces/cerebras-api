public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionResponse: Hashable, Sendable, JSON.Coded {
        public var choices: [Cerebras.ChatCompletionChoice]
        public var created: Int64
        public var id: String
        public var model: String
        public let object: Cerebras.ChatCompletionResponse.Object
        public var systemFingerprint: String
        public var serviceTier: String?
        public var timeInfo: Cerebras.TimeInfo?
        public var usage: Cerebras.Usage?

        public init(
            choices: [Cerebras.ChatCompletionChoice],
            created: Int64,
            id: String,
            model: String,
            systemFingerprint: String,
            serviceTier: String? = nil,
            timeInfo: Cerebras.TimeInfo? = nil,
            usage: Cerebras.Usage? = nil
        ) {
            self.choices = choices
            self.created = created
            self.id = id
            self.model = model
            self.systemFingerprint = systemFingerprint
            self.serviceTier = serviceTier
            self.timeInfo = timeInfo
            self.usage = usage
            self.object = .chatCompletion
        }

        private init(
            choices: [Cerebras.ChatCompletionChoice],
            created: Int64,
            id: String,
            model: String,
            object: Cerebras.ChatCompletionResponse.Object,
            systemFingerprint: String,
            serviceTier: String?,
            timeInfo: Cerebras.TimeInfo?,
            usage: Cerebras.Usage?
        ) {
            self.choices = choices
            self.created = created
            self.id = id
            self.model = model
            self.object = object
            self.systemFingerprint = systemFingerprint
            self.serviceTier = serviceTier
            self.timeInfo = timeInfo
            self.usage = usage
        }
    }
}

extension Cerebras.ChatCompletionResponse.Object {
    public var description: String { rawValue }
}

extension Cerebras.ChatCompletionResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatCompletion = "chat.completion"
    }
}
