public import JSON

extension Cerebras {
    public enum CreateChatCompletionResponse: Hashable, Sendable, JSON.Coded {
        indirect case chatCompletion(Cerebras.ChatCompletionResponse)
        indirect case chatCompletionChunk(Cerebras.ChatChunkResponse)
        indirect case errorChunkResponse(Cerebras.ErrorChunkResponse)
        case other(JSON)
        public static var coder: Cerebras.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["object"] == .string("chat.completion") { return .chatCompletion(try Cerebras.ChatCompletionResponse.coder.parse(json: json)) }
                    if json.isObject && json["object"] == .string("chat.completion.chunk") { return .chatCompletionChunk(try Cerebras.ChatChunkResponse.coder.parse(json: json)) }
                    if json.isObject && Cerebras.has(json, ["status_code", "error"]) { return .errorChunkResponse(try Cerebras.ErrorChunkResponse.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .chatCompletion(let value): try Cerebras.ChatCompletionResponse.coder.json(value)
                    case .chatCompletionChunk(let value): try Cerebras.ChatChunkResponse.coder.json(value)
                    case .errorChunkResponse(let value): try Cerebras.ErrorChunkResponse.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
