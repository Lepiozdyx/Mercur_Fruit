import SwiftUI

struct ContentView: View {

    @StateObject private var router = AppRouter()

    var body: some View {
        NavigationStack(path: $router.path) {
            MainMenuView()
                .navigationDestination(for: AppRoute.self) { route in
                    switch route {
                    case .settings:
                        SettingsView()
                    case .instructions:
                        InstructionsView()
                    case .category:
                        CategoryView()
                    case .gameMode(let category):
                        GameModeView(category: category)
                    case .game(let category, let mode):
                        GameView(category: category, mode: mode)
                    }
                }
        }
        .environmentObject(router)
    }
}

#Preview {
    ContentView()
}
