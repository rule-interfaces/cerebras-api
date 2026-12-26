public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorChunkContent: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var id: String?
        public var message: String?
        public var param: String?
        public var type: String?

        public init(code: String? = nil, id: String? = nil, message: String? = nil, param: String? = nil, type: String? = nil) {
            self.code = code
            self.id = id
            self.message = message
            self.param = param
            self.type = type
        }
    }
}
