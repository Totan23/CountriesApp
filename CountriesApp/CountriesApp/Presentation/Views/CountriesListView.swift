import SwiftUI

struct CountriesListView: View {
    @EnvironmentObject var container: AppContainer
    @StateObject var vm: CountriesListViewModel

    var body: some View {
        VStack(spacing: 0) {
            SearchHeaderView(text: $vm.searchText, isLoading: vm.isSearching)
            content
        }
        .navigationTitle("Countries")
        .task { vm.onAppear() }
    }

    @ViewBuilder
    private var content: some View {
        switch vm.phase {
        case .idle, .loading:
            LoadingView()
        case .failure(let message):
            ErrorStateView(message: message) {
                Task { await vm.reloadRespectingSearch() }
            }
        case .success:
            List(vm.countries) { country in
                NavigationLink(value: country) {
                    CountryRowView(
                        country: country,
                        isFavorite: vm.favorites.contains(country.id)
                    )
                }
            }
            .id(vm.favorites)
            .navigationDestination(for: Country.self) { country in
                CountryDetailView(
                    vm: .init(
                        country: country,
                        observeFavorites: container.observeFavorites,
                        toggleFavorite: container.toggleFavorite
                    )
                )
            }
        }
    }
}
