public import JSON
public import JSON_Macros

extension Cerebras {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatacenterLocation: Hashable, Sendable, JSON.Coded {
        public var countryCode: String

        public init(countryCode: String) {
            self.countryCode = countryCode
        }
    }
}
