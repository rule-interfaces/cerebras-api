public import JSON

extension Cerebras {
    public enum CreateCompletionResponse: Hashable, Sendable, JSON.Coded {
        indirect case textCompletion(Cerebras.CompletionResponse)
        indirect case errorChunkResponse(Cerebras.ErrorChunkResponse)
        case other(JSON)
        public static var coder: Cerebras.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["object"] == .string("text_completion") { return .textCompletion(try Cerebras.CompletionResponse.coder.parse(json: json)) }
                    if json.isObject && Cerebras.has(json, ["status_code", "error"]) { return .errorChunkResponse(try Cerebras.ErrorChunkResponse.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .textCompletion(let value): try Cerebras.CompletionResponse.coder.json(value)
                    case .errorChunkResponse(let value): try Cerebras.ErrorChunkResponse.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
