import Foundation

protocol FavoritesStore {
    func load() -> Set<String>
    func save(_ ids: Set<String>)
}
