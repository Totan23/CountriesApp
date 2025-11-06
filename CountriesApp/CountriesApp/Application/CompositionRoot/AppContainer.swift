import Foundation

final class AppContainer: ObservableObject {
    let apiClient: APIClient
    let countryRepository: CountryRepository
    let favoritesRepository: FavoritesRepository

    let fetchAllCountries: FetchAllCountriesUseCase
    let searchCountries: SearchCountriesUseCase
    let toggleFavorite: ToggleFavoriteUseCase
    let observeFavorites: ObserveFavoritesUseCase

    init(apiClient: APIClient,
         countryRepository: CountryRepository,
         favoritesRepository: FavoritesRepository) {
        self.apiClient = apiClient
        self.countryRepository = countryRepository
        self.favoritesRepository = favoritesRepository

        self.fetchAllCountries = .init(repository: countryRepository)
        self.searchCountries   = .init(repository: countryRepository)
        self.toggleFavorite    = .init(repository: favoritesRepository)
        self.observeFavorites  = .init(repository: favoritesRepository)
    }
}

extension AppContainer {
    static var live: AppContainer {
        let client = APIClient()
        let favoritesStore = UserDefaultsFavoritesStore()
        let favoritesRepo  = FavoritesRepositoryImpl(store: favoritesStore)
        let countriesRepo  = CountryRepositoryImpl(api: RestCountriesAPI(client: client))
        return AppContainer(apiClient: client,
                            countryRepository: countriesRepo,
                            favoritesRepository: favoritesRepo)
    }
}
