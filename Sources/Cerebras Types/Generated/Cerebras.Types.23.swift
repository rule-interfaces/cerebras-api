import Coder_Macros
public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelMetadataList: Hashable, Sendable, JSON.Coded {
        public var data: [Cerebras.ModelMetadata]
        @Absent(Cerebras.ModelMetadataList.Object.list)
        public let object: Cerebras.ModelMetadataList.Object

        public init(data: [Cerebras.ModelMetadata]) {
            self.data = data
            self.object = .list
        }

        private init(data: [Cerebras.ModelMetadata], object: Cerebras.ModelMetadataList.Object) {
            self.data = data
            self.object = object
        }
    }
}

extension Cerebras.ModelMetadataList.Object {
    public var description: String { rawValue }
}

extension Cerebras.ModelMetadataList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
