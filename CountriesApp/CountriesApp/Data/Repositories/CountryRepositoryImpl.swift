import Foundation

final class CountryRepositoryImpl: CountryRepository {
    private let api: RestCountriesAPI
    init(api: RestCountriesAPI) { self.api = api }

    func fetchAll() async throws -> [Country] {
        try await api.all().map(Country.from)
    }

    func search(name: String) async throws -> [Country] {
        try await api.search(name: name).map(Country.from)
    }

    func fetchByCodes(_ codes: [String]) async throws -> [Country] {
        try await api.byCodes(codes).map(Country.from)
    }
}
