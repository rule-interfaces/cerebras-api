public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompletionResponse: Hashable, Sendable, JSON.Coded {
        public var choices: [Cerebras.CompletionChoice]
        public var created: Int64
        public var id: String
        public var model: String
        public var object: String
        public var systemFingerprint: String
        public var timeInfo: Cerebras.TimeInfo?
        public var usage: Cerebras.Usage?

        public init(
            choices: [Cerebras.CompletionChoice],
            created: Int64,
            id: String,
            model: String,
            object: String,
            systemFingerprint: String,
            timeInfo: Cerebras.TimeInfo? = nil,
            usage: Cerebras.Usage? = nil
        ) {
            self.choices = choices
            self.created = created
            self.id = id
            self.model = model
            self.object = object
            self.systemFingerprint = systemFingerprint
            self.timeInfo = timeInfo
            self.usage = usage
        }
    }
}
