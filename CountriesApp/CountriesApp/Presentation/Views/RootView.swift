import SwiftUI

struct RootView: View {
    @EnvironmentObject var container: AppContainer

    var body: some View {
        TabView {
            NavigationStack {
                CountriesListView(vm: .init(fetchAll: container.fetchAllCountries,
                                            searchUC: container.searchCountries,
                                            observeFavorites: container.observeFavorites,
                                            toggleFavorite: container.toggleFavorite))
            }
            .tabItem { Label("All", systemImage: "globe") }

            NavigationStack {
                FavoritesView(
                    vm: .init(fetchAll: container.fetchAllCountries,
                              observeFavorites: container.observeFavorites)
                )
            }
            .tabItem { Label("Favorites", systemImage: "star.fill") }
        }
    }
}
