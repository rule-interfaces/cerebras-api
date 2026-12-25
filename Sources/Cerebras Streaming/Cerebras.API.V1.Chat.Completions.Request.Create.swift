#if Streaming
    public import Cerebras
    public import HTTP_Router_Interface

    extension Cerebras.API.V1.Chat.Completions.Request.Create {
        public func streamed<Transport: HTTP.Transport>(
            headers: Cerebras.API.V1.Chat.Completions.Request.CreateHeaders = .init(),
            over transport: Transport
        ) async throws(Cerebras.Failure) -> Cerebras.Events<Cerebras.ChatChunkResponse, Transport.Chunks> {
            var request = self
            request.stream = true
            return try await .opened(.v1(.chat(.completions(.create(headers, request)))), over: transport)
        }
    }
#endif
