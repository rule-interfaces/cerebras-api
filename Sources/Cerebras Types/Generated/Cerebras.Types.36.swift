public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageUrlContent: Hashable, Sendable, JSON.Coded {
        public var imageUrl: Cerebras.ImageUrl
        public let type: Cerebras.ImageUrlContent.TypeValue

        public init(imageUrl: Cerebras.ImageUrl) {
            self.imageUrl = imageUrl
            self.type = .imageUrl
        }

        private init(imageUrl: Cerebras.ImageUrl, type: Cerebras.ImageUrlContent.TypeValue) {
            self.imageUrl = imageUrl
            self.type = type
        }
    }
}

extension Cerebras.ImageUrlContent.TypeValue {
    public var description: String { rawValue }
}

extension Cerebras.ImageUrlContent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageUrl = "image_url"
    }
}
