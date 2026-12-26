import Coder_Macros
public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelMetadata: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Absent(Cerebras.ModelMetadata.Object.model)
        public let object: Cerebras.ModelMetadata.Object
        public var created: Int64?
        public var ownedBy: String?

        public init(id: String, created: Int64? = nil, ownedBy: String? = nil) {
            self.id = id
            self.created = created
            self.ownedBy = ownedBy
            self.object = .model
        }

        private init(id: String, object: Cerebras.ModelMetadata.Object, created: Int64?, ownedBy: String?) {
            self.id = id
            self.object = object
            self.created = created
            self.ownedBy = ownedBy
        }
    }
}

extension Cerebras.ModelMetadata.Object {
    public var description: String { rawValue }
}

extension Cerebras.ModelMetadata {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case model
    }
}
