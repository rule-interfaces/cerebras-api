public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageContent: Hashable, Sendable, JSON.Coded {
        public var image: String
        public let type: Cerebras.ImageContent.TypeValue

        public init(image: String) {
            self.image = image
            self.type = .image
        }

        private init(image: String, type: Cerebras.ImageContent.TypeValue) {
            self.image = image
            self.type = type
        }
    }
}

extension Cerebras.ImageContent.TypeValue {
    public var description: String { rawValue }
}

extension Cerebras.ImageContent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case image
    }
}
