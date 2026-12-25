#if HTTPClient
    public import Cerebras
    public import HTTP_Client
    import IETF_RFC_3986
    public import IETF_RFC_6750
    public import IETF_RFC_9110

    extension Cerebras {
        public static func client(token: IETF.RFC.`6750`.Bearer, over client: HTTP.Client) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            try client
                .origin(IETF.RFC.`3986`.URI(unchecked: "https://api.cerebras.ai"))
                .header(IETF.RFC.`9110`.Field(name: .init(unchecked: "Accept"), value: .init(unchecked: "application/json")))
                .bearer(token)
        }
    }
#endif
