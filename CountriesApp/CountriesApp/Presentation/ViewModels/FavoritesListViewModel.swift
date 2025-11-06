import Foundation
import Combine

@MainActor
final class FavoritesListViewModel: ObservableObject {
    @Published var phase: ViewPhase = .idle
    @Published var countries: [Country] = []

    private let fetchAll: FetchAllCountriesUseCase
    private let observeFavorites: ObserveFavoritesUseCase
    private var bag = Set<AnyCancellable>()
    private var didLoad = false

    init(fetchAll: FetchAllCountriesUseCase,
         observeFavorites: ObserveFavoritesUseCase) {
        self.fetchAll = fetchAll
        self.observeFavorites = observeFavorites
        
        observeFavorites.publisher
            .receive(on: DispatchQueue.main)
            .sink { [weak self] _ in
                Task { await self?.reload() }
            }
            .store(in: &bag)
    }

    func onAppear() {
        guard !didLoad else { return }
        didLoad = true
        Task { await reload() }
    }

    func reload() async {
        phase = .loading
        let ids = observeFavorites.snapshot()
        do {
            let all = try await fetchAll.execute()
            self.countries = all.filter { ids.contains($0.id) }
            phase = .success
        } catch {
            phase = .failure(error.localizedDescription)
        }
    }
}
