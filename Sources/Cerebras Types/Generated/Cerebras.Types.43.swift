public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorChunkResponse: Hashable, Sendable, JSON.Coded {
        public var error: Cerebras.ErrorChunkContent
        public var statusCode: Int64

        public init(error: Cerebras.ErrorChunkContent, statusCode: Int64) {
            self.error = error
            self.statusCode = statusCode
        }
    }
}
