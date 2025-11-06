import SwiftUI

struct CountryDetailView: View {
    @StateObject var vm: CountryDetailViewModel

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    AsyncImage(url: vm.country.flagPNG) { phase in
                        switch phase {
                        case .empty: ProgressView()
                        case .success(let img): img.resizable().scaledToFit().frame(height: 80).clipShape(RoundedRectangle(cornerRadius: 8))
                        case .failure: Image(systemName: "flag.fill")
                        @unknown default: EmptyView()
                        }
                    }
                    Spacer()
                    FavoriteStarButton(isOn: vm.isFavorite) { vm.onFavoriteTap() }
                }
                Text(vm.country.name).font(.title.bold())
                if let capital = vm.country.capital { LabeledContent("Capital", value: capital) }
                LabeledContent("Region", value: vm.country.region)
                if let pop = vm.country.population { LabeledContent("Population", value: "\(pop)") }
                if let area = vm.country.area { LabeledContent("Area", value: "\(area) km²") }
                if !vm.country.currencies.isEmpty { LabeledContent("Currencies", value: vm.country.currencies.map { $0.code }.joined(separator: ", ")) }
                if !vm.country.languages.isEmpty { LabeledContent("Languages", value: vm.country.languages.joined(separator: ", ")) }
            }
            .padding()
        }
        .navigationTitle(vm.country.name)
    }
}
