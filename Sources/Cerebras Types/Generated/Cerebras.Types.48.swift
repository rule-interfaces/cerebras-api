public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageUrl: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var detail: Cerebras.ImageUrl.Detail?

        public init(url: String, detail: Cerebras.ImageUrl.Detail? = nil) {
            self.url = url
            self.detail = detail
        }
    }
}

extension Cerebras.ImageUrl.Detail {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "original": .original
            case "auto": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .original: "original"
        case .auto: "auto"
        case .other(let value): value
        }
    }
}

extension Cerebras.ImageUrl {
    public enum Detail: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case original
        case auto
        case other(String)
    }
}
