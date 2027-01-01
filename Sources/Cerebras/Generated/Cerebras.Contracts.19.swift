public import Async_Sequence
public import Cerebras_Types

extension Cerebras.Path.V1 {
    public struct Completions: Sendable {
        package let contract: CerebrasContracts.API
    }
}

extension Cerebras.Path.V1 {
    public var completions: Cerebras.Path.V1.Completions { .init(contract: contract) }
}

extension Cerebras.Path.V1.Completions {
    public func create(
        model: String,
        prompt: CerebrasContracts.API.V1.Completions.Request.Create.Prompt,
        bestOf: Int64? = nil,
        echo: Bool? = nil,
        frequencyPenalty: Double? = nil,
        grammarRoot: String? = nil,
        logitBias: [String: Double]? = nil,
        logprobs: Int64? = nil,
        maxTokens: Int64? = nil,
        minTokens: Int64? = nil,
        n: Int64? = nil,
        presencePenalty: Double? = nil,
        promptCacheKey: String? = nil,
        reasoningFormat: CerebrasContracts.API.V1.Completions.Request.Create.ReasoningFormat? = nil,
        returnRawTokens: Bool? = nil,
        seed: Int64? = nil,
        stop: CerebrasContracts.API.V1.Completions.Request.Create.Stop? = nil,
        streamOptions: Cerebras.StreamOptions? = nil,
        suffix: String? = nil,
        temperature: Double? = nil,
        topP: Double? = nil,
        user: String? = nil,
        xDelayTime: Double? = nil
    ) async throws(Cerebras.Failure) -> Cerebras.CreateCompletionResponse {
        try await self.contract.v1.completions.create(
            CerebrasContracts.API.V1.Completions.Request.CreateHeaders(xDelayTime: xDelayTime),
            CerebrasContracts.API.V1.Completions.Request.Create(
                model: model,
                prompt: prompt,
                bestOf: bestOf,
                echo: echo,
                frequencyPenalty: frequencyPenalty,
                grammarRoot: grammarRoot,
                logitBias: logitBias,
                logprobs: logprobs,
                maxTokens: maxTokens,
                minTokens: minTokens,
                n: n,
                presencePenalty: presencePenalty,
                promptCacheKey: promptCacheKey,
                reasoningFormat: reasoningFormat,
                returnRawTokens: returnRawTokens,
                seed: seed,
                stop: stop,
                streamOptions: streamOptions,
                suffix: suffix,
                temperature: temperature,
                topP: topP,
                user: user
            )
        )
    }

    public func createStream(
        model: String,
        prompt: CerebrasContracts.API.V1.Completions.Request.Create.Prompt,
        bestOf: Int64? = nil,
        echo: Bool? = nil,
        frequencyPenalty: Double? = nil,
        grammarRoot: String? = nil,
        logitBias: [String: Double]? = nil,
        logprobs: Int64? = nil,
        maxTokens: Int64? = nil,
        minTokens: Int64? = nil,
        n: Int64? = nil,
        presencePenalty: Double? = nil,
        promptCacheKey: String? = nil,
        reasoningFormat: CerebrasContracts.API.V1.Completions.Request.Create.ReasoningFormat? = nil,
        returnRawTokens: Bool? = nil,
        seed: Int64? = nil,
        stop: CerebrasContracts.API.V1.Completions.Request.Create.Stop? = nil,
        streamOptions: Cerebras.StreamOptions? = nil,
        suffix: String? = nil,
        temperature: Double? = nil,
        topP: Double? = nil,
        user: String? = nil,
        xDelayTime: Double? = nil
    ) async throws(Cerebras.Failure) -> Async.Sequence.Witness<Cerebras.CompletionResponse, Cerebras.Failure> {
        try await self.contract.v1.completions.createStream(
            CerebrasContracts.API.V1.Completions.Request.CreateHeaders(xDelayTime: xDelayTime),
            CerebrasContracts.API.V1.Completions.Request.Create(
                model: model,
                prompt: prompt,
                bestOf: bestOf,
                echo: echo,
                frequencyPenalty: frequencyPenalty,
                grammarRoot: grammarRoot,
                logitBias: logitBias,
                logprobs: logprobs,
                maxTokens: maxTokens,
                minTokens: minTokens,
                n: n,
                presencePenalty: presencePenalty,
                promptCacheKey: promptCacheKey,
                reasoningFormat: reasoningFormat,
                returnRawTokens: returnRawTokens,
                seed: seed,
                stop: stop,
                streamOptions: streamOptions,
                suffix: suffix,
                temperature: temperature,
                topP: topP,
                user: user
            )
        )
    }
}
