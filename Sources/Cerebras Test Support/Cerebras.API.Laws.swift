public import Cerebras

extension Cerebras.API {
    @frozen
    public enum Laws {}
}

extension Cerebras.API.Laws {
    public static func reads(_ call: Cerebras.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Cerebras.API.router)
    }
}
