import Cerebras
import Cerebras_Test_Support
import Interface_Test_Support
import Standard_Library_Extensions_Test_Support
import Testing

@Suite
struct `Cerebras Call Tests` {
    @Test(.hang)
    func `a user names a call type and calls it through the public import`() async throws {
        let get: Cerebras.API.V1.Models.GetModelId.Type = Cerebras.API.V1.Models.GetModelId.self
        let call: Cerebras.API.Call = .v1(.models(.getModelId(modelId: "llama3.1-8b", .init())))
        let cerebras = Cerebras.API.holding(Interface::Interface.Recording())

        let model = try await cerebras.v1.models.get(modelId: "llama3.1-8b", .init())

        #expect(model == .modelMetadata(.init(id: "llama3.1-8b")))
        #expect(try Cerebras.API.router.request(for: call).target.reference == "/v1/models/llama3.1-8b")
        _ = get
    }
}
