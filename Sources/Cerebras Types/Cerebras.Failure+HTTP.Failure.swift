public import Byte
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
import IETF_RFC_9110
import JSON

extension Cerebras.Failure: HTTP.Failure {
    public static var refusal: Refusal { Refusal() }

    public static func unreachable(_ error: any Swift.Error) -> Self { .unreachable }

    public static func unreadable(_ error: HTTP.Router.Error) -> Self { .unreadable }

    public static func interrupted(by error: [Byte]) -> Self {
        do throws(JSON.Error) {
            let chunk = try Cerebras.ErrorChunkResponse.coder.parse(error.span)
            return .refused(.init(Int(chunk.statusCode)), reason: chunk.error.message)
        } catch {
            return .unreadable
        }
    }
}
