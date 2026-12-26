import Coder_Macros
public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HuggingFaceModelsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Cerebras.HuggingFaceModel]
        @Absent(Cerebras.HuggingFaceModelsResponse.Object.list)
        public let object: Cerebras.HuggingFaceModelsResponse.Object

        public init(data: [Cerebras.HuggingFaceModel]) {
            self.data = data
            self.object = .list
        }

        private init(data: [Cerebras.HuggingFaceModel], object: Cerebras.HuggingFaceModelsResponse.Object) {
            self.data = data
            self.object = object
        }
    }
}

extension Cerebras.HuggingFaceModelsResponse.Object {
    public var description: String { rawValue }
}

extension Cerebras.HuggingFaceModelsResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
