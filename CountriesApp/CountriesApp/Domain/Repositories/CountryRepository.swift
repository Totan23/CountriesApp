import Foundation

public protocol CountryRepository {
    func fetchAll() async throws -> [Country]
    func search(name: String) async throws -> [Country]
    func fetchByCodes(_ codes: [String]) async throws -> [Country]
}
