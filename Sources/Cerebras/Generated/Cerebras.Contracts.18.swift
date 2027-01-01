public import Async_Sequence
public import Cerebras_Types
public import JSON

extension Cerebras.Path.V1.Chat {
    public struct Completions: Sendable {
        package let contract: CerebrasContracts.API
    }
}

extension Cerebras.Path.V1.Chat {
    public var completions: Cerebras.Path.V1.Chat.Completions { .init(contract: contract) }
}

extension Cerebras.Path.V1.Chat.Completions {
    public func create(
        messages: [CerebrasContracts.API.V1.Chat.Completions.Request.Create.Messages],
        model: String,
        clearThinking: Bool? = nil,
        disableReasoning: Bool? = nil,
        frequencyPenalty: Double? = nil,
        logitBias: [String: Double]? = nil,
        logprobs: Bool? = nil,
        maxCompletionTokens: Int64? = nil,
        maxTokens: Int64? = nil,
        minCompletionTokens: Int64? = nil,
        minTokens: Int64? = nil,
        modelParameters: JSON? = nil,
        n: Int64? = nil,
        parallelToolCalls: Bool? = nil,
        prediction: Cerebras.Prediction? = nil,
        presencePenalty: Double? = nil,
        promptCacheKey: String? = nil,
        reasoningEffort: CerebrasContracts.API.V1.Chat.Completions.Request.Create.ReasoningEffort? = nil,
        reasoningFormat: CerebrasContracts.API.V1.Chat.Completions.Request.Create.ReasoningFormat? = nil,
        responseFormat: CerebrasContracts.API.V1.Chat.Completions.Request.Create.ResponseFormat? = nil,
        seed: Int64? = nil,
        serviceTier: CerebrasContracts.API.V1.Chat.Completions.Request.Create.ServiceTier? = nil,
        stop: CerebrasContracts.API.V1.Chat.Completions.Request.Create.Stop? = nil,
        streamOptions: Cerebras.StreamOptions? = nil,
        temperature: Double? = nil,
        toolChoice: CerebrasContracts.API.V1.Chat.Completions.Request.Create.ToolChoice? = nil,
        tools: [Cerebras.Tool]? = nil,
        topLogprobs: Int64? = nil,
        topP: Double? = nil,
        user: String? = nil,
        xDelayTime: Double? = nil
    ) async throws(Cerebras.Failure) -> Cerebras.CreateChatCompletionResponse {
        try await self.contract.v1.chat.completions.create(
            CerebrasContracts.API.V1.Chat.Completions.Request.CreateHeaders(xDelayTime: xDelayTime),
            CerebrasContracts.API.V1.Chat.Completions.Request.Create(
                messages: messages,
                model: model,
                clearThinking: clearThinking,
                disableReasoning: disableReasoning,
                frequencyPenalty: frequencyPenalty,
                logitBias: logitBias,
                logprobs: logprobs,
                maxCompletionTokens: maxCompletionTokens,
                maxTokens: maxTokens,
                minCompletionTokens: minCompletionTokens,
                minTokens: minTokens,
                modelParameters: modelParameters,
                n: n,
                parallelToolCalls: parallelToolCalls,
                prediction: prediction,
                presencePenalty: presencePenalty,
                promptCacheKey: promptCacheKey,
                reasoningEffort: reasoningEffort,
                reasoningFormat: reasoningFormat,
                responseFormat: responseFormat,
                seed: seed,
                serviceTier: serviceTier,
                stop: stop,
                streamOptions: streamOptions,
                temperature: temperature,
                toolChoice: toolChoice,
                tools: tools,
                topLogprobs: topLogprobs,
                topP: topP,
                user: user
            )
        )
    }

    public func createStream(
        messages: [CerebrasContracts.API.V1.Chat.Completions.Request.Create.Messages],
        model: String,
        clearThinking: Bool? = nil,
        disableReasoning: Bool? = nil,
        frequencyPenalty: Double? = nil,
        logitBias: [String: Double]? = nil,
        logprobs: Bool? = nil,
        maxCompletionTokens: Int64? = nil,
        maxTokens: Int64? = nil,
        minCompletionTokens: Int64? = nil,
        minTokens: Int64? = nil,
        modelParameters: JSON? = nil,
        n: Int64? = nil,
        parallelToolCalls: Bool? = nil,
        prediction: Cerebras.Prediction? = nil,
        presencePenalty: Double? = nil,
        promptCacheKey: String? = nil,
        reasoningEffort: CerebrasContracts.API.V1.Chat.Completions.Request.Create.ReasoningEffort? = nil,
        reasoningFormat: CerebrasContracts.API.V1.Chat.Completions.Request.Create.ReasoningFormat? = nil,
        responseFormat: CerebrasContracts.API.V1.Chat.Completions.Request.Create.ResponseFormat? = nil,
        seed: Int64? = nil,
        serviceTier: CerebrasContracts.API.V1.Chat.Completions.Request.Create.ServiceTier? = nil,
        stop: CerebrasContracts.API.V1.Chat.Completions.Request.Create.Stop? = nil,
        streamOptions: Cerebras.StreamOptions? = nil,
        temperature: Double? = nil,
        toolChoice: CerebrasContracts.API.V1.Chat.Completions.Request.Create.ToolChoice? = nil,
        tools: [Cerebras.Tool]? = nil,
        topLogprobs: Int64? = nil,
        topP: Double? = nil,
        user: String? = nil,
        xDelayTime: Double? = nil
    ) async throws(Cerebras.Failure) -> Async.Sequence.Witness<Cerebras.ChatChunkResponse, Cerebras.Failure> {
        try await self.contract.v1.chat.completions.createStream(
            CerebrasContracts.API.V1.Chat.Completions.Request.CreateHeaders(xDelayTime: xDelayTime),
            CerebrasContracts.API.V1.Chat.Completions.Request.Create(
                messages: messages,
                model: model,
                clearThinking: clearThinking,
                disableReasoning: disableReasoning,
                frequencyPenalty: frequencyPenalty,
                logitBias: logitBias,
                logprobs: logprobs,
                maxCompletionTokens: maxCompletionTokens,
                maxTokens: maxTokens,
                minCompletionTokens: minCompletionTokens,
                minTokens: minTokens,
                modelParameters: modelParameters,
                n: n,
                parallelToolCalls: parallelToolCalls,
                prediction: prediction,
                presencePenalty: presencePenalty,
                promptCacheKey: promptCacheKey,
                reasoningEffort: reasoningEffort,
                reasoningFormat: reasoningFormat,
                responseFormat: responseFormat,
                seed: seed,
                serviceTier: serviceTier,
                stop: stop,
                streamOptions: streamOptions,
                temperature: temperature,
                toolChoice: toolChoice,
                tools: tools,
                topLogprobs: topLogprobs,
                topP: topP,
                user: user
            )
        )
    }
}
