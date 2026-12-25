#if Streaming
    public import Cerebras
    public import HTTP_Router_Interface

    extension Cerebras.API.V1.Completions.Request.Create {
        public func streamed<Transport: HTTP.Transport>(
            headers: Cerebras.API.V1.Completions.Request.CreateHeaders = .init(),
            over transport: Transport
        ) async throws(Cerebras.Failure) -> Cerebras.Events<Cerebras.CompletionResponse, Transport.Chunks> {
            var request = self
            request.stream = true
            return try await .opened(.v1(.completions(.create(headers, request))), over: transport)
        }
    }
#endif
