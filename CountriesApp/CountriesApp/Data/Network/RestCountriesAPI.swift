import Foundation

struct RestCountriesAPI {
    let client: APIClient
    let baseURL = "https://restcountries.com"

    func all() async throws -> [CountryDTO] {
        let ep = EP.all
        let req = try ep.makeRequest(baseURL: baseURL)
        return try await client.request(req)
    }

    func search(name: String) async throws -> [CountryDTO] {
        let ep = EP.search(name: name)
        let req = try ep.makeRequest(baseURL: baseURL)
        return try await client.request(req)
    }

    func byCodes(_ codes: [String]) async throws -> [CountryDTO] {
        let ep = EP.byCodes(codes: codes)
        let req = try ep.makeRequest(baseURL: baseURL)
        return try await client.request(req)
    }
}

extension RestCountriesAPI {
    enum EP: Endpoint {
        case all
        case search(name: String)
        case byCodes(codes: [String])

        var path: String {
            switch self {
            case .all:
                return "/v3.1/all"
            case .search(let name):
                let safe = name.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? name
                return "/v3.1/name/\(safe)"
            case .byCodes:
                return "/v3.1/alpha"
            }
        }

        var query: [URLQueryItem] {
            let fields = "name,flags,capital,region,subregion,population,area,timezones,currencies,languages"

            switch self {
            case .all:
                return [URLQueryItem(name: "fields", value: fields)]
            case .search:
                return [
                    URLQueryItem(name: "fullText", value: "false"),
                    URLQueryItem(name: "fields", value: fields)
                ]
            case .byCodes(let codes):
                let joined = codes.filter { !$0.isEmpty }.joined(separator: ",")
                return [
                    URLQueryItem(name: "codes", value: joined),
                    URLQueryItem(name: "fields", value: fields)
                ]
            }
        }
    }
}
