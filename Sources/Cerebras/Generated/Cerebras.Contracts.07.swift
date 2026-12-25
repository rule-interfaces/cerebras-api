public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension Cerebras.API.V1 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Models: Models.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Cerebras.API.V1.Models.Request.GetQueryQuery) async throws(Cerebras.Failure) -> Cerebras.API.V1.Models.Reply.GetQuery
            func get(modelId: String, _ query: Cerebras.API.V1.Models.Request.GetModelIdQuery) async throws(Cerebras.Failure) -> Cerebras.API.V1.Models.Reply.GetModelId
        }
    }
}

extension Cerebras.API.V1.Models: HTTP.Interface {}

extension Cerebras.API.V1.Models.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/models"
        HTTP.Query.form(Cerebras.API.V1.Models.Request.GetQueryQuery.self)
    }
}

extension Cerebras.API.V1.Models.GetModelId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/models"
        \.modelId
        HTTP.Query.form(Cerebras.API.V1.Models.Request.GetModelIdQuery.self)
    }
}

extension Cerebras.API.V1.Models {
    public enum Request {}
}

extension Cerebras.API.V1.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var format: Cerebras.API.V1.Models.Request.GetQueryQuery.Format?

        public init(format: Cerebras.API.V1.Models.Request.GetQueryQuery.Format? = nil) {
            self.format = format
        }
    }
}

extension Cerebras.API.V1.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetModelIdQuery: Hashable, Sendable, Form.Coded {
        public var format: Cerebras.API.V1.Models.Request.GetModelIdQuery.Format?

        public init(format: Cerebras.API.V1.Models.Request.GetModelIdQuery.Format? = nil) {
            self.format = format
        }
    }
}

extension Cerebras.API.V1.Models {
    public enum Reply {}
}

extension Cerebras.API.V1.Models.Reply {
    public enum GetQuery: Hashable, Sendable, JSON.Coded {
        indirect case list(Cerebras.ModelMetadataList)
        indirect case openRouterModelsResponse(Cerebras.OpenRouterModelsResponse)
        indirect case listValue(Cerebras.HuggingFaceModelsResponse)
        case other(JSON)
        public static var coder: Cerebras.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Cerebras.has(json, ["data"]) {
                        do throws(JSON.Error) { return .list(try Cerebras.ModelMetadataList.coder.parse(json: json)) } catch {}
                    }
                    if json.isObject && Cerebras.has(json, ["data"]) {
                        do throws(JSON.Error) { return .openRouterModelsResponse(try Cerebras.OpenRouterModelsResponse.coder.parse(json: json)) } catch {}
                    }
                    if json.isObject && Cerebras.has(json, ["data"]) { return .listValue(try Cerebras.HuggingFaceModelsResponse.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .list(let value): try Cerebras.ModelMetadataList.coder.json(value)
                    case .openRouterModelsResponse(let value): try Cerebras.OpenRouterModelsResponse.coder.json(value)
                    case .listValue(let value): try Cerebras.HuggingFaceModelsResponse.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Cerebras.API.V1.Models.Reply {
    public enum GetModelId: Hashable, Sendable, JSON.Coded {
        indirect case model(Cerebras.ModelMetadata)
        indirect case openRouterModel(Cerebras.OpenRouterModel)
        indirect case modelValue(Cerebras.HuggingFaceModel)
        indirect case modelValueValue(Cerebras.PublicModel)
        case other(JSON)
        public static var coder: Cerebras.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Cerebras.has(json, ["id", "created", "owned_by", "name", "description", "pricing", "capabilities", "supported_parameters", "architecture", "limits"]) {
                        return .modelValueValue(try Cerebras.PublicModel.coder.parse(json: json))
                    }
                    if json.isObject && Cerebras.has(json, ["id", "name", "created", "context_length", "max_output_length", "pricing"]) {
                        return .openRouterModel(try Cerebras.OpenRouterModel.coder.parse(json: json))
                    }
                    if json.isObject && Cerebras.has(json, ["id", "created", "owned_by", "context_length", "pricing"]) { return .modelValue(try Cerebras.HuggingFaceModel.coder.parse(json: json)) }
                    if json.isObject && Cerebras.has(json, ["id"]) { return .model(try Cerebras.ModelMetadata.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .model(let value): try Cerebras.ModelMetadata.coder.json(value)
                    case .openRouterModel(let value): try Cerebras.OpenRouterModel.coder.json(value)
                    case .modelValue(let value): try Cerebras.HuggingFaceModel.coder.json(value)
                    case .modelValueValue(let value): try Cerebras.PublicModel.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Cerebras.API.V1.Models.Request.GetQueryQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded {
        case `default`
        case openrouter
        case huggingface
    }
}

extension Cerebras.API.V1.Models.Request.GetModelIdQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded {
        case `default`
        case openrouter
        case huggingface
    }
}
