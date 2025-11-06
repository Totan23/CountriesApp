import SwiftUI

struct ErrorStateView: View {
    let message: String
    let retry: () -> Void
    var body: some View {
        VStack(spacing: 12) {
            Text("Error").font(.title2.bold())
            Text(message).multilineTextAlignment(.center)
            Button("Retry", action: retry)
        }
        .padding()
    }
}
