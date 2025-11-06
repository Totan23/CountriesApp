import Foundation
import Combine

public struct FetchAllCountriesUseCase {
    private let repository: CountryRepository
    public init(repository: CountryRepository) { self.repository = repository }
    public func execute() async throws -> [Country] { try await repository.fetchAll() }
}

public struct SearchCountriesUseCase {
    private let repository: CountryRepository
    public init(repository: CountryRepository) { self.repository = repository }
    public func execute(name: String) async throws -> [Country] { try await repository.search(name: name) }
}

public struct ToggleFavoriteUseCase {
    private let repository: FavoritesRepository
    public init(repository: FavoritesRepository) { self.repository = repository }
    public func execute(id: String) { repository.toggleFavorite(id) }
}

public struct ObserveFavoritesUseCase {
    private let repository: FavoritesRepository
    public init(repository: FavoritesRepository) { self.repository = repository }
    public var publisher: AnyPublisher<Set<String>, Never> { repository.favoritesPublisher }
    public func snapshot() -> Set<String> { repository.favoriteIDs() }
}
