public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelArchitecture: Hashable, Sendable, JSON.Coded {
        public var modality: Cerebras.ModelArchitecture.Modality
        public var tokenizer: String
        public var instructType: String?

        public init(modality: Cerebras.ModelArchitecture.Modality, tokenizer: String, instructType: String? = nil) {
            self.modality = modality
            self.tokenizer = tokenizer
            self.instructType = instructType
        }
    }
}

extension Cerebras.ModelArchitecture.Modality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "text+vision": .textVision
            case "multimodal": .multimodal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .textVision: "text+vision"
        case .multimodal: "multimodal"
        case .other(let value): value
        }
    }
}

extension Cerebras.ModelArchitecture {
    public enum Modality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case textVision
        case multimodal
        case other(String)
    }
}
