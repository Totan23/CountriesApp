import Foundation
import Combine

@MainActor
final class CountriesListViewModel: ObservableObject {
    @Published var phase: ViewPhase = .idle
    @Published var countries: [Country] = []
    @Published var favorites: Set<String> = []
    @Published var searchText: String = ""
    @Published var isSearching: Bool = false
    @Published var favoritesVersion: Int = 0

    private let fetchAll: FetchAllCountriesUseCase
    private let searchUC: SearchCountriesUseCase
    private let observeFavorites: ObserveFavoritesUseCase
    private let toggleFavoriteUC: ToggleFavoriteUseCase

    private var bag = Set<AnyCancellable>()
    private var didLoad = false

    init(fetchAll: FetchAllCountriesUseCase,
         searchUC: SearchCountriesUseCase,
         observeFavorites: ObserveFavoritesUseCase,
         toggleFavorite: ToggleFavoriteUseCase) {
        self.fetchAll = fetchAll
        self.searchUC = searchUC
        self.observeFavorites = observeFavorites
        self.toggleFavoriteUC = toggleFavorite

        bindFavorites()
        bindSearch()
    }

    func onAppear() {
        guard !didLoad else { return }
        didLoad = true
        Task { await loadAll() }
    }

    private func bindFavorites() {
        favorites = observeFavorites.snapshot()
        favoritesVersion &+= 1
        
        observeFavorites.publisher
            .receive(on: DispatchQueue.main)
            .sink { [weak self] ids in
                self?.favorites = ids
                self?.favoritesVersion &+= 1
            }
            .store(in: &bag)
    }

    private func bindSearch() {
        $searchText
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .removeDuplicates()
            .debounce(for: .milliseconds(350), scheduler: DispatchQueue.main)
            .sink { [weak self] text in
                guard let self else { return }
                if text.count < 2 {
                    Task { await self.loadAll() }
                } else {
                    self.isSearching = true
                    Task { await self.performSearch(text: text) }
                }
            }
            .store(in: &bag)
    }

    func loadAll() async {
        phase = .loading
        do {
            let all = try await fetchAll.execute()
            countries = all
            phase = .success
        } catch {
            phase = .failure(error.localizedDescription)
        }
    }

    private func performSearch(text: String) async {
        do {
            let result = try await searchUC.execute(name: text)
            
            if self.searchText.trimmingCharacters(in: .whitespacesAndNewlines) == text {
                self.countries = result
                self.phase = .success
            }
        } catch is CancellationError {
            
        } catch {
            
        }
        self.isSearching = false
    }
    
    func toggleFavorite(id: String) { toggleFavoriteUC.execute(id: id) }
    
    func reloadRespectingSearch() async {
        let text = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        if text.count < 2 {
            await loadAll()
        } else {
            isSearching = true
            await performSearch(text: text)
        }
    }
}
