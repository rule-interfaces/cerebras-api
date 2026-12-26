public import JSON
public import JSON_Macros

extension Cerebras.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var message: String?
        public var error: JSON?
        public var detail: JSON?

        public init(message: String? = nil, error: JSON? = nil, detail: JSON? = nil) {
            self.message = message
            self.error = error
            self.detail = detail
        }
    }
}

extension Cerebras.Failure.Explanation {
    public var reason: String? {
        if let message { return message }
        if let error { return Self.text(error.isObject ? error["message"] : error) }
        guard let detail else { return nil }
        return Self.text(detail.isArray ? detail[0]["msg"] : detail)
    }

    private static func text(_ json: JSON) -> String? {
        do throws(JSON.Error) {
            return try String.coder.parse(json: json)
        } catch {
            return nil
        }
    }
}
