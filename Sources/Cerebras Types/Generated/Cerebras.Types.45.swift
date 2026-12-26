public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeInfo: Hashable, Sendable, JSON.Coded {
        public var completionTime: Double?
        public var created: Double?
        public var promptTime: Double?
        public var queueTime: Double?
        public var totalTime: Double?

        public init(completionTime: Double? = nil, created: Double? = nil, promptTime: Double? = nil, queueTime: Double? = nil, totalTime: Double? = nil) {
            self.completionTime = completionTime
            self.created = created
            self.promptTime = promptTime
            self.queueTime = queueTime
            self.totalTime = totalTime
        }
    }
}
