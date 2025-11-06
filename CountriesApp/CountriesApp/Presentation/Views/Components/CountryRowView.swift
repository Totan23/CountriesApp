import SwiftUI

struct CountryRowView: View {
    let country: Country
    let isFavorite: Bool

    var body: some View {
        HStack(spacing: 12) {
            AsyncImage(url: country.flagPNG) { phase in
                switch phase {
                case .empty: ProgressView()
                case .success(let img): img.resizable().scaledToFill().frame(width: 48, height: 32).clipShape(RoundedRectangle(cornerRadius: 6))
                case .failure: Image(systemName: "flag")
                @unknown default: EmptyView()
                }
            }
            VStack(alignment: .leading) {
                Text(country.name).font(.headline)
                Text(country.region).font(.subheadline).foregroundStyle(.secondary)
            }
            Spacer()
            if isFavorite { Image(systemName: "star.fill").foregroundStyle(.yellow) }
        }
        .padding(.vertical, 6)
    }
}
