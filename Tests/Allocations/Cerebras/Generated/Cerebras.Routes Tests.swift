#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cerebras
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CerebrasContracts.API.Public.V1.Models.GetQuery.route", expected: 2) { Benchmark.consume(CerebrasContracts.API.Public.V1.Models.GetQuery.route) }
            Self.record("CerebrasContracts.API.Public.V1.Models.GetModelId.route", expected: 2) { Benchmark.consume(CerebrasContracts.API.Public.V1.Models.GetModelId.route) }
            Self.record("CerebrasContracts.API.V1.Chat.Completions.Create.route", expected: 2) { Benchmark.consume(CerebrasContracts.API.V1.Chat.Completions.Create.route) }
            Self.record("CerebrasContracts.API.V1.Chat.Completions.CreateStream.route", expected: 2) { Benchmark.consume(CerebrasContracts.API.V1.Chat.Completions.CreateStream.route) }
            Self.record("CerebrasContracts.API.V1.Completions.Create.route", expected: 2) { Benchmark.consume(CerebrasContracts.API.V1.Completions.Create.route) }
            Self.record("CerebrasContracts.API.V1.Completions.CreateStream.route", expected: 2) { Benchmark.consume(CerebrasContracts.API.V1.Completions.CreateStream.route) }
            Self.record("CerebrasContracts.API.V1.Models.GetQuery.route", expected: 2) { Benchmark.consume(CerebrasContracts.API.V1.Models.GetQuery.route) }
            Self.record("CerebrasContracts.API.V1.Models.GetModelId.route", expected: 2) { Benchmark.consume(CerebrasContracts.API.V1.Models.GetModelId.route) }
            Self.record("CerebrasContracts.API.V1.TcpWarming.Get.route", expected: 2) { Benchmark.consume(CerebrasContracts.API.V1.TcpWarming.Get.route) }
        }
    }
#endif
