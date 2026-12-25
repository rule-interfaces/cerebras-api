public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SupportedParameters: Hashable, Sendable, JSON.Coded {
        public var frequencyPenalty: Bool?
        public var logitBias: Bool?
        public var logprobs: Bool?
        public var maxCompletionTokens: Bool?
        public var presencePenalty: Bool?
        public var repetitionPenalty: Bool?
        public var seed: Bool?
        public var stop: Bool?
        public var temperature: Bool?
        public var topLogprobs: Bool?
        public var topP: Bool?

        public init(
            frequencyPenalty: Bool? = nil,
            logitBias: Bool? = nil,
            logprobs: Bool? = nil,
            maxCompletionTokens: Bool? = nil,
            presencePenalty: Bool? = nil,
            repetitionPenalty: Bool? = nil,
            seed: Bool? = nil,
            stop: Bool? = nil,
            temperature: Bool? = nil,
            topLogprobs: Bool? = nil,
            topP: Bool? = nil
        ) {
            self.frequencyPenalty = frequencyPenalty
            self.logitBias = logitBias
            self.logprobs = logprobs
            self.maxCompletionTokens = maxCompletionTokens
            self.presencePenalty = presencePenalty
            self.repetitionPenalty = repetitionPenalty
            self.seed = seed
            self.stop = stop
            self.temperature = temperature
            self.topLogprobs = topLogprobs
            self.topP = topP
        }
    }
}
