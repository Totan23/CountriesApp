import Foundation

final class UserDefaultsFavoritesStore: FavoritesStore {
    private let key = "favorite_countries"
    private let defaults: UserDefaults
    private let _stream: StreamPair<Set<String>>
    private var cache: Set<String>

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        self._stream = StreamPair<Set<String>>()
        if let data = defaults.data(forKey: key),
           let set = try? JSONDecoder().decode(Set<String>.self, from: data) {
            self.cache = set
        } else {
            self.cache = []
        }
    }

    func load() -> Set<String> { cache }

    func save(_ ids: Set<String>) {
        cache = ids
        if let data = try? JSONEncoder().encode(ids) {
            defaults.set(data, forKey: key)
        }
        _stream.continuation.yield(ids)
    }

    var stream: AsyncStream<Set<String>> { _stream.stream }
}

final class StreamPair<Element> {
    let stream: AsyncStream<Element>
    let continuation: AsyncStream<Element>.Continuation
    init() {
        var c: AsyncStream<Element>.Continuation!
        self.stream = AsyncStream<Element> { cont in c = cont }
        self.continuation = c
    }
}
