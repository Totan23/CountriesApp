import Foundation
import Combine

final class FavoritesRepositoryImpl: FavoritesRepository {
    private let store: UserDefaultsFavoritesStore
    private var ids: Set<String> {
        didSet {
            store.save(ids)
            subject.send(ids)
        }
    }
    private let subject: CurrentValueSubject<Set<String>, Never>

    init(store: UserDefaultsFavoritesStore) {
        self.store = store
        let initial = store.load()
        self.ids = initial
        self.subject = .init(initial)
    }

    // MARK: FavoritesRepository
    var favoritesPublisher: AnyPublisher<Set<String>, Never> { subject.eraseToAnyPublisher() }
    func favoriteIDs() -> Set<String> { ids }
    func isFavorite(_ id: String) -> Bool { ids.contains(id) }

    func toggleFavorite(_ id: String) {
        if ids.contains(id) { ids.remove(id) } else { ids.insert(id) }
    }
}
