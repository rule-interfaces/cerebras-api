public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HuggingFaceCapabilities: Hashable, Sendable, JSON.Coded {
        public var functionCalling: Bool?
        public var streaming: Bool?
        public var structuredOutputs: Bool?
        public var vision: Bool?

        public init(functionCalling: Bool? = nil, streaming: Bool? = nil, structuredOutputs: Bool? = nil, vision: Bool? = nil) {
            self.functionCalling = functionCalling
            self.streaming = streaming
            self.structuredOutputs = structuredOutputs
            self.vision = vision
        }
    }
}
