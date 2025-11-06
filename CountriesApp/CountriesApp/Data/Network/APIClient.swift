import Foundation

public enum APIError: Error {
    case invalidURL
    case transport(Error)
    case decoding(Error)
    case badStatus(Int)
}

extension APIError: LocalizedError {
    public var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .transport(let e):
            return "Network error: \(e.localizedDescription)"
        case .decoding(let e):
            return "Decoding error: \(e.localizedDescription)"
        case .badStatus(let code):
            return "HTTP error: \(code)"
        }
    }
}

public final class APIClient {
    private let session: URLSession
    public init(session: URLSession = .shared) { self.session = session }

    public func request<T: Decodable>(_ request: URLRequest, as type: T.Type = T.self) async throws -> T {
        let (data, response): (Data, URLResponse)
        do {
            (data, response) = try await session.data(for: request)
        }
        catch {
            throw APIError.transport(error)
        }
        
        guard let http = response as? HTTPURLResponse else { throw APIError.badStatus(-1) }
        guard (200..<300).contains(http.statusCode) else { throw APIError.badStatus(http.statusCode) }
        
        do {
            return try Self.decoder.decode(T.self, from: data)
        } catch {
            if let s = String(data: data, encoding: .utf8) { print(s) }
            throw APIError.decoding(error)
        }
    }

    private static let decoder: JSONDecoder = {
        let d = JSONDecoder()
        d.keyDecodingStrategy = .convertFromSnakeCase
        return d
    }()
}
