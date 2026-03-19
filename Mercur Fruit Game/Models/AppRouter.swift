import SwiftUI

enum AppRoute: Hashable {
    case settings
    case instructions
    case category
    case gameMode(GameCategory)
    case game(GameCategory, GameMode)
}

final class AppRouter: ObservableObject {
    @Published var path: [AppRoute] = []

    func popToRoot() {
        path = []
    }

    func popToCategory() {
        guard path.count >= 2 else { path = []; return }
        path.removeLast(2)
    }
}
