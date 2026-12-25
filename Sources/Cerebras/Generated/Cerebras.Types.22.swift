public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelMetadata: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var created: Int64?
        public var object: String?
        public var ownedBy: String?

        public init(id: String, created: Int64? = nil, object: String? = nil, ownedBy: String? = nil) {
            self.id = id
            self.created = created
            self.object = object
            self.ownedBy = ownedBy
        }
    }
}
