import SwiftUI

struct FavoriteStarButton: View {
    let isOn: Bool
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            Image(systemName: isOn ? "star.fill" : "star")
                .imageScale(.large)
                .symbolEffect(.bounce, value: isOn)
        }
        .buttonStyle(.bordered)
    }
}
