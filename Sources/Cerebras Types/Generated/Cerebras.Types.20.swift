public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatChunkResponse: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var id: String
        public var model: String
        public let object: Cerebras.ChatChunkResponse.Object
        public var systemFingerprint: String
        public var choices: [Cerebras.ChatChunkChoice]?
        public var serviceTier: String?
        public var timeInfo: Cerebras.TimeInfo?
        public var usage: Cerebras.Usage?

        public init(
            created: Int64,
            id: String,
            model: String,
            systemFingerprint: String,
            choices: [Cerebras.ChatChunkChoice]? = nil,
            serviceTier: String? = nil,
            timeInfo: Cerebras.TimeInfo? = nil,
            usage: Cerebras.Usage? = nil
        ) {
            self.created = created
            self.id = id
            self.model = model
            self.systemFingerprint = systemFingerprint
            self.choices = choices
            self.serviceTier = serviceTier
            self.timeInfo = timeInfo
            self.usage = usage
            self.object = .chatCompletionChunk
        }

        private init(
            created: Int64,
            id: String,
            model: String,
            object: Cerebras.ChatChunkResponse.Object,
            systemFingerprint: String,
            choices: [Cerebras.ChatChunkChoice]?,
            serviceTier: String?,
            timeInfo: Cerebras.TimeInfo?,
            usage: Cerebras.Usage?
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

extension Cerebras.ChatChunkResponse.Object {
    public var description: String { rawValue }
}

extension Cerebras.ChatChunkResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatCompletionChunk = "chat.completion.chunk"
    }
}
