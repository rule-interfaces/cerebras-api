public import Cerebras_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension CerebrasContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Models: Models.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CerebrasContracts.API.V1.Models.Request.GetQuery) async throws(Cerebras.Failure) -> CerebrasContracts.API.V1.Models.Reply.GetQuery
            func get(modelId: String, _ query: CerebrasContracts.API.V1.Models.Request.GetModelIdQuery) async throws(Cerebras.Failure) -> CerebrasContracts.API.V1.Models.Reply.GetModelId
        }
    }
}

extension CerebrasContracts.API.V1.Models: HTTP.Interface {}

extension CerebrasContracts.API.V1.Models.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/models"
        HTTP.Query.form(CerebrasContracts.API.V1.Models.Request.GetQuery.self)
    }
}

extension CerebrasContracts.API.V1.Models.GetModelId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/models"
        \.modelId
        HTTP.Query.form(CerebrasContracts.API.V1.Models.Request.GetModelIdQuery.self)
    }
}

extension CerebrasContracts.API.V1.Models {
    public enum Request {}
}

extension CerebrasContracts.API.V1.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var format: CerebrasContracts.API.V1.Models.Request.GetQuery.Format?

        public init(format: CerebrasContracts.API.V1.Models.Request.GetQuery.Format? = nil) {
            self.format = format
        }
    }
}

extension CerebrasContracts.API.V1.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetModelIdQuery: Hashable, Sendable, Form.Coded {
        public var format: CerebrasContracts.API.V1.Models.Request.GetModelIdQuery.Format?

        public init(format: CerebrasContracts.API.V1.Models.Request.GetModelIdQuery.Format? = nil) {
            self.format = format
        }
    }
}

extension CerebrasContracts.API.V1.Models {
    public enum Reply {}
}

extension CerebrasContracts.API.V1.Models.Reply {
    public enum GetQuery: Hashable, Sendable, JSON.Coded {
        indirect case modelMetadataList(Cerebras.ModelMetadataList)
        indirect case openRouterModelsResponse(Cerebras.OpenRouterModelsResponse)
        indirect case huggingFaceModelsResponse(Cerebras.HuggingFaceModelsResponse)
        case other(JSON)
    }
}

extension CerebrasContracts.API.V1.Models.Reply {
    public enum GetModelId: Hashable, Sendable, JSON.Coded {
        indirect case modelMetadata(Cerebras.ModelMetadata)
        indirect case openRouterModel(Cerebras.OpenRouterModel)
        indirect case huggingFaceModel(Cerebras.HuggingFaceModel)
        indirect case publicModel(Cerebras.PublicModel)
        case other(JSON)
    }
}

extension CerebrasContracts.API.V1.Models.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CerebrasContracts.API.V1.Models.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case openrouter
        case huggingface
    }
}

extension CerebrasContracts.API.V1.Models.Reply.GetQuery {
    public static var coder: Cerebras.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["object"] == .string("list") {
                    do throws(JSON.Error) {
                        return .modelMetadataList(try Cerebras.ModelMetadataList.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["object"] == .string("list") { return .huggingFaceModelsResponse(try Cerebras.HuggingFaceModelsResponse.coder.parse(json: json)) }
                if json.isObject && Cerebras.has(json, ["data"]) { return .openRouterModelsResponse(try Cerebras.OpenRouterModelsResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .modelMetadataList(let value): try Cerebras.ModelMetadataList.coder.json(value)
                case .openRouterModelsResponse(let value): try Cerebras.OpenRouterModelsResponse.coder.json(value)
                case .huggingFaceModelsResponse(let value): try Cerebras.HuggingFaceModelsResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CerebrasContracts.API.V1.Models.Request.GetModelIdQuery.Format {
    public var description: String { rawValue }
}

extension CerebrasContracts.API.V1.Models.Request.GetModelIdQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case openrouter
        case huggingface
    }
}

extension CerebrasContracts.API.V1.Models.Reply.GetModelId {
    public static var coder: Cerebras.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["object"] == .string("model") {
                    do throws(JSON.Error) {
                        return .publicModel(try Cerebras.PublicModel.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["object"] == .string("model") {
                    do throws(JSON.Error) {
                        return .huggingFaceModel(try Cerebras.HuggingFaceModel.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["object"] == .string("model") { return .modelMetadata(try Cerebras.ModelMetadata.coder.parse(json: json)) }
                if json.isObject && Cerebras.has(json, ["id", "name", "created", "context_length", "max_output_length", "pricing"]) {
                    return .openRouterModel(try Cerebras.OpenRouterModel.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .modelMetadata(let value): try Cerebras.ModelMetadata.coder.json(value)
                case .openRouterModel(let value): try Cerebras.OpenRouterModel.coder.json(value)
                case .huggingFaceModel(let value): try Cerebras.HuggingFaceModel.coder.json(value)
                case .publicModel(let value): try Cerebras.PublicModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
