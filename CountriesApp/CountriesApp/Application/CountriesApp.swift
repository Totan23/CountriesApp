import SwiftUI

@main
struct CountriesApp: App {
    @StateObject private var container = AppContainer.live

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(container)
        }
    }
}
