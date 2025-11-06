import SwiftUI

struct SearchHeaderView: View {
    @Binding var text: String
    var isLoading: Bool = false

    var body: some View {
        VStack(spacing: 8) {
            HStack {
                Image(systemName: "magnifyingglass")
                TextField("Search countries", text: $text)
                    .textInputAutocapitalization(.never)
                    .disableAutocorrection(true)
                if isLoading {
                    ProgressView().scaleEffect(0.8)
                }
            }
            .padding(10)
            .background(RoundedRectangle(cornerRadius: 10).stroke(Color.secondary.opacity(0.25)))
            
            Color.clear.frame(height: 8)
        }
        .padding([.horizontal, .top])
    }
}
