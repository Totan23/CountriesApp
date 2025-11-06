import Foundation
import Combine

@MainActor
final class CountryDetailViewModel: ObservableObject {
    @Published var isFavorite: Bool
    let country: Country

    private let observeFavorites: ObserveFavoritesUseCase
    private let toggleFavorite: ToggleFavoriteUseCase
    private var bag = Set<AnyCancellable>()

    init(country: Country,
         observeFavorites: ObserveFavoritesUseCase,
         toggleFavorite: ToggleFavoriteUseCase) {
        self.country = country
        self.observeFavorites = observeFavorites
        self.toggleFavorite = toggleFavorite
        self.isFavorite = observeFavorites.snapshot().contains(country.id)
        
        observeFavorites.publisher
            .map { $0.contains(country.id) }
            .removeDuplicates()
            .receive(on: DispatchQueue.main)
            .sink { [weak self] value in self?.isFavorite = value }
            .store(in: &bag)
    }

    func onFavoriteTap() {
        isFavorite.toggle()
        toggleFavorite.execute(id: country.id)
    }
}
