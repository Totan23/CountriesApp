import Foundation
import Combine

public protocol FavoritesRepository {
    var favoritesPublisher: AnyPublisher<Set<String>, Never> { get }
    func favoriteIDs() -> Set<String>
    func isFavorite(_ id: String) -> Bool
    func toggleFavorite(_ id: String)
}
