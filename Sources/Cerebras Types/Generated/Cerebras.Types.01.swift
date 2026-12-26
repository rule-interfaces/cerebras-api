import Coder_Macros
public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicModelsListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Cerebras.PublicModel]
        @Absent(Cerebras.PublicModelsListResponse.Object.list)
        public let object: Cerebras.PublicModelsListResponse.Object

        public init(data: [Cerebras.PublicModel]) {
            self.data = data
            self.object = .list
        }

        private init(data: [Cerebras.PublicModel], object: Cerebras.PublicModelsListResponse.Object) {
            self.data = data
            self.object = object
        }
    }
}

extension Cerebras.PublicModelsListResponse.Object {
    public var description: String { rawValue }
}

extension Cerebras.PublicModelsListResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
