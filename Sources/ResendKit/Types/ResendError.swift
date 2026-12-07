/// An error that `ResendClient` throws when Resend answers a request with a status code other than success.
///
/// The error carries only the status code, so it is safe to log: neither the request nor the response body is included.
public struct ResendError: Error, Hashable, Sendable, CustomStringConvertible {
    /// HTTP status code of Resend's response.
    public let statusCode: Int

    /// Creates a new `ResendError`.
    ///
    /// - Parameter statusCode: HTTP status code of Resend's response.
    public init(statusCode: Int) {
        self.statusCode = statusCode
    }

    public var description: String {
        "Resend responded with status code \(statusCode)"
    }
}
