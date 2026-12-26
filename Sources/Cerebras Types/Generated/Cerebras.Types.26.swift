public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelCapabilities: Hashable, Sendable, JSON.Coded {
        public var functionCalling: Bool?
        public var jsonMode: Bool?
        public var parallelToolCalls: Bool?
        public var reasoning: Bool?
        public var responseFormat: Bool?
        public var streaming: Bool?
        public var structuredOutputs: Bool?
        public var toolChoice: Bool?
        public var tools: Bool?
        public var vision: Bool?

        public init(
            functionCalling: Bool? = nil,
            jsonMode: Bool? = nil,
            parallelToolCalls: Bool? = nil,
            reasoning: Bool? = nil,
            responseFormat: Bool? = nil,
            streaming: Bool? = nil,
            structuredOutputs: Bool? = nil,
            toolChoice: Bool? = nil,
            tools: Bool? = nil,
            vision: Bool? = nil
        ) {
            self.functionCalling = functionCalling
            self.jsonMode = jsonMode
            self.parallelToolCalls = parallelToolCalls
            self.reasoning = reasoning
            self.responseFormat = responseFormat
            self.streaming = streaming
            self.structuredOutputs = structuredOutputs
            self.toolChoice = toolChoice
            self.tools = tools
            self.vision = vision
        }
    }
}
