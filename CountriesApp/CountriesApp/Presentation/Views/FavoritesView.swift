import SwiftUI

struct FavoritesView: View {
    @EnvironmentObject var container: AppContainer
    @StateObject var vm: FavoritesListViewModel

    var body: some View {
        content
            .navigationTitle("Favorites")
            .task { vm.onAppear() }
    }

    @ViewBuilder
    private var content: some View {
        switch vm.phase {
        case .idle, .loading:
            LoadingView()

        case .failure(let message):
            ErrorStateView(message: message) { Task { await vm.reload() } }

        case .success:
            if vm.countries.isEmpty {
                Text("No favorites yet")
            } else {
                List(vm.countries) { c in
                    NavigationLink(value: c) {
                        CountryRowView(country: c, isFavorite: true)
                    }
                }
                .navigationDestination(for: Country.self) { c in
                    CountryDetailView(
                        vm: .init(
                            country: c,
                            observeFavorites: container.observeFavorites,
                            toggleFavorite: container.toggleFavorite
                        )
                    )
                }
            }
        }
    }
}
