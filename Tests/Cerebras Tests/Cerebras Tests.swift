import Byte
import Cerebras
import JSON
import Testing

extension Cerebras {
    @Suite
    struct Test {
        @Suite
        struct Unit {}

        @Suite
        struct Integration {}
    }
}

extension Cerebras.Test.Unit {
    static func roundTrip<Value: JSON.Coded>(_ type: Value.Type, _ text: String, writes expected: String) throws {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        let value = try Value.coder.parse(bytes.span)
        _ = try Value.coder.json(value)
        var out: [UInt8] = []
        try Value.coder.serialize(value, into: &out)
        #expect(Swift::String(decoding: out, as: UTF8.self) == expected)
    }
}

extension Cerebras.Test.Unit {
    @Test
    func `the description's examples of ChatChunkResponse are read and written`() throws {
        try Self.roundTrip(
            Cerebras.ChatChunkResponse.self,
            #"{"choices":[{"delta":{"role":"assistant"},"index":0}],"created":1721088719,"id":"response_1721","model":"llama3.1-8b","object":"chat.completion.chunk","system_fingerprint":"88719"}"#,
            writes:
                #"{"created":1721088719,"id":"response_1721","model":"llama3.1-8b","object":"chat.completion.chunk","system_fingerprint":"88719","choices":[{"index":0,"delta":{"role":"assistant"}}]}"#
        )
        try Self.roundTrip(
            Cerebras.ChatChunkResponse.self,
            #"{"choices":[{"delta":{"content":"Generative "},"index":0}],"created":1721088719,"id":"response_1721","model":"llama3.1-8b","object":"chat.completion.chunk","system_fingerprint":"88719"}"#,
            writes:
                #"{"created":1721088719,"id":"response_1721","model":"llama3.1-8b","object":"chat.completion.chunk","system_fingerprint":"88719","choices":[{"index":0,"delta":{"content":"Generative "}}]}"#
        )
        try Self.roundTrip(
            Cerebras.ChatChunkResponse.self,
            #"{"choices":[{"delta":{},"finish_reason":"stop","index":0}],"created":1721088719,"id":"response_1721","model":"llama3.1-8b","object":"chat.completion.chunk","system_fingerprint":"88719","time_info":{"completion_time":0.44,"prompt_time":0.02,"queue_time":0.0,"total_time":0.46},"usage":{"completion_tokens":1020,"prompt_tokens":40,"prompt_tokens_details":{"cached_tokens":1020},"total_tokens":1060}}"#,
            writes:
                #"{"created":1721088719,"id":"response_1721","model":"llama3.1-8b","object":"chat.completion.chunk","system_fingerprint":"88719","choices":[{"index":0,"delta":{},"finish_reason":"stop"}],"time_info":{"completion_time":0.44,"prompt_time":0.02,"queue_time":0.0,"total_time":0.46},"usage":{"completion_tokens":1020,"prompt_tokens":40,"prompt_tokens_details":{"cached_tokens":1020},"total_tokens":1060}}"#
        )
    }

    @Test
    func `the description's examples of ChatCompletionRequest are read and written`() throws {
        try Self.roundTrip(
            Cerebras.API.V1.Chat.Completions.Request.Create.self,
            #"{"max_completion_tokens":-1,"messages":[{"content":"You are a helpful assistant running on a CS-3 hardware at Cerebras Systems","role":"system"},{"content":"What is Generative AI?","role":"user"}],"min_tokens":1000,"model":"llama3.1-8b","seed":0,"stop_sequence":null,"stream":false,"temperature":0,"top_p":1}"#,
            writes:
                #"{"messages":[{"content":"You are a helpful assistant running on a CS-3 hardware at Cerebras Systems","role":"system"},{"content":"What is Generative AI?","role":"user"}],"model":"llama3.1-8b","max_completion_tokens":-1,"min_tokens":1000,"seed":0,"stream":false,"temperature":0.0,"top_p":1.0}"#
        )
    }

    @Test
    func `the description's examples of ChatCompletionResponse are read and written`() throws {
        try Self.roundTrip(
            Cerebras.ChatCompletionResponse.self,
            #"{"choices":[{"finish_reason":"stop","index":0,"message":{"content":"Generative AI is a subfield of artificial intelligence that focuses on generating new, original content, such as images, music, text, or videos. These models are trained on large datasets and learn to recognize patterns, relationships, and structures within the data, allowing them to generate new content that is similar in style, tone, or characteristics to the training data. \n \n Generative AI models can be categorized into two main types: Generative Adversarial Networks (GANs) and Variational Autoencoders (VAEs). GANs consist of two neural networks: a generator and a discriminator. The generator creates new content, while the discriminator evaluates the generated content and tells the generator whether it's realistic or not. VAEs are neural networks that learn to compress and reconstruct data. \n \n Generative AI has numerous applications across various industries, including art and design, content generation, data augmentation, and recommendation systems. Some examples of Generative AI in action include Deep Dream Generator, Amper Music, and DALL-E. \n \n In summary, Generative AI is a powerful technology that enables the creation of new, original content using machine learning models. It has the potential to revolutionize various industries and create new opportunities for artists, designers, and content creators.","role":"assistant"}}],"created":1721088719,"id":"response_1721","model":"llama3.1-8b","object":"chat.completion","system_fingerprint":"88719","time_info":{"completion_time":0.44,"prompt_time":0.02,"queue_time":0.0,"total_time":0.46},"usage":{"completion_tokens":1020,"prompt_tokens":40,"prompt_tokens_details":{"cached_tokens":1020},"total_tokens":1060}}"#,
            writes:
                #"{"choices":[{"index":0,"message":{"role":"assistant","content":"Generative AI is a subfield of artificial intelligence that focuses on generating new, original content, such as images, music, text, or videos. These models are trained on large datasets and learn to recognize patterns, relationships, and structures within the data, allowing them to generate new content that is similar in style, tone, or characteristics to the training data. \n \n Generative AI models can be categorized into two main types: Generative Adversarial Networks (GANs) and Variational Autoencoders (VAEs). GANs consist of two neural networks: a generator and a discriminator. The generator creates new content, while the discriminator evaluates the generated content and tells the generator whether it's realistic or not. VAEs are neural networks that learn to compress and reconstruct data. \n \n Generative AI has numerous applications across various industries, including art and design, content generation, data augmentation, and recommendation systems. Some examples of Generative AI in action include Deep Dream Generator, Amper Music, and DALL-E. \n \n In summary, Generative AI is a powerful technology that enables the creation of new, original content using machine learning models. It has the potential to revolutionize various industries and create new opportunities for artists, designers, and content creators."},"finish_reason":"stop"}],"created":1721088719,"id":"response_1721","model":"llama3.1-8b","object":"chat.completion","system_fingerprint":"88719","time_info":{"completion_time":0.44,"prompt_time":0.02,"queue_time":0.0,"total_time":0.46},"usage":{"completion_tokens":1020,"prompt_tokens":40,"prompt_tokens_details":{"cached_tokens":1020},"total_tokens":1060}}"#
        )
    }

    @Test
    func `the description's examples of CompletionRequest are read and written`() throws {
        try Self.roundTrip(
            Cerebras.API.V1.Completions.Request.Create.self,
            #"{"model":"llama3.1-70b","prompt":"Micheael Jordan is born in ","stream":true}"#,
            writes: #"{"model":"llama3.1-70b","prompt":"Micheael Jordan is born in ","stream":true}"#
        )
    }

    @Test
    func `the description's examples of CompletionResponse are read and written`() throws {
        try Self.roundTrip(
            Cerebras.CompletionResponse.self,
            #"{"choices":[{"finish_reason":"stop","index":0,"text":"Generative AI is a subfield of artificial intelligence that focuses on generating new, original content, such as images, music, text, or videos. These models are trained on large datasets and learn to recognize patterns, relationships, and structures within the data, allowing them to generate new content that is similar in style, tone, or characteristics to the training data. \n \n Generative AI models can be categorized into two main types: Generative Adversarial Networks (GANs) and Variational Autoencoders (VAEs). GANs consist of two neural networks: a generator and a discriminator. The generator creates new content, while the discriminator evaluates the generated content and tells the generator whether it's realistic or not. VAEs are neural networks that learn to compress and reconstruct data. \n \n Generative AI has numerous applications across various industries, including art and design, content generation, data augmentation, and recommendation systems. Some examples of Generative AI in action include Deep Dream Generator, Amper Music, and DALL-E. \n \n In summary, Generative AI is a powerful technology that enables the creation of new, original content using machine learning models. It has the potential to revolutionize various industries and create new opportunities for artists, designers, and content creators."}],"created":1721088719,"id":"response_1721","model":"llama3.1-8b","object":"text_completion","system_fingerprint":"88719","time_info":{"completion_time":0.44,"prompt_time":0.02,"queue_time":0.0,"total_time":0.46},"usage":{"completion_tokens":1020,"prompt_tokens":40,"total_tokens":1060}}"#,
            writes:
                #"{"choices":[{"index":0,"finish_reason":"stop","text":"Generative AI is a subfield of artificial intelligence that focuses on generating new, original content, such as images, music, text, or videos. These models are trained on large datasets and learn to recognize patterns, relationships, and structures within the data, allowing them to generate new content that is similar in style, tone, or characteristics to the training data. \n \n Generative AI models can be categorized into two main types: Generative Adversarial Networks (GANs) and Variational Autoencoders (VAEs). GANs consist of two neural networks: a generator and a discriminator. The generator creates new content, while the discriminator evaluates the generated content and tells the generator whether it's realistic or not. VAEs are neural networks that learn to compress and reconstruct data. \n \n Generative AI has numerous applications across various industries, including art and design, content generation, data augmentation, and recommendation systems. Some examples of Generative AI in action include Deep Dream Generator, Amper Music, and DALL-E. \n \n In summary, Generative AI is a powerful technology that enables the creation of new, original content using machine learning models. It has the potential to revolutionize various industries and create new opportunities for artists, designers, and content creators."}],"created":1721088719,"id":"response_1721","model":"llama3.1-8b","object":"text_completion","system_fingerprint":"88719","time_info":{"completion_time":0.44,"prompt_time":0.02,"queue_time":0.0,"total_time":0.46},"usage":{"completion_tokens":1020,"prompt_tokens":40,"total_tokens":1060}}"#
        )
    }

    @Test
    func `the description's examples of CompletionTokensDetails are read and written`() throws {
        try Self.roundTrip(
            Cerebras.CompletionTokensDetails.self,
            #"{"accepted_prediction_tokens":900,"rejected_prediction_tokens":100}"#,
            writes: #"{"accepted_prediction_tokens":900,"rejected_prediction_tokens":100}"#
        )
    }

    @Test
    func `the description's examples of ModelPricing are read and written`() throws {
        try Self.roundTrip(Cerebras.ModelPricing.self, #"{"completion":"0.0000001","prompt":"0.0000001"}"#, writes: #"{"completion":"0.0000001","prompt":"0.0000001"}"#)
    }

    @Test
    func `the description's examples of PromptTokensDetails are read and written`() throws {
        try Self.roundTrip(Cerebras.PromptTokensDetails.self, #"{"cached_tokens":1020,"image_tokens":256}"#, writes: #"{"cached_tokens":1020,"image_tokens":256}"#)
    }

    @Test
    func `the description's examples of TimeInfo are read and written`() throws {
        try Self.roundTrip(
            Cerebras.TimeInfo.self,
            #"{"completion_time":0.44,"prompt_time":0.02,"queue_time":0.0,"total_time":0.46}"#,
            writes: #"{"completion_time":0.44,"prompt_time":0.02,"queue_time":0.0,"total_time":0.46}"#
        )
    }

    @Test
    func `the description's examples of Usage are read and written`() throws {
        try Self.roundTrip(
            Cerebras.Usage.self,
            #"{"completion_tokens":1020,"prompt_tokens":40,"prompt_tokens_details":{"cached_tokens":1020},"total_tokens":1060}"#,
            writes: #"{"completion_tokens":1020,"prompt_tokens":40,"prompt_tokens_details":{"cached_tokens":1020},"total_tokens":1060}"#
        )
    }
}
