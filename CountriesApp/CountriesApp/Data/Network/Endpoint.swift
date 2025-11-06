import Foundation

protocol Endpoint {
    var path: String { get }
    var query: [URLQueryItem] { get }
}

extension Endpoint {
    func makeRequest(baseURL: String) throws -> URLRequest {
        guard let base = URL(string: baseURL) else { throw APIError.invalidURL }
        var comps = URLComponents()
        comps.scheme = base.scheme
        comps.host = base.host
        comps.path = path

        let items = query.compactMap { item -> URLQueryItem? in
            guard let v = item.value, !v.isEmpty else { return nil }
            return item
        }
        
        comps.queryItems = items.isEmpty ? nil : items

        guard let url = comps.url else { throw APIError.invalidURL }
        var req = URLRequest(url: url)
        req.httpMethod = "GET"
        req.setValue("application/json", forHTTPHeaderField: "Accept")
        return req
    }
}
