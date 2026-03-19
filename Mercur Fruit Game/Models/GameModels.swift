import Foundation

enum GameCategory: String, CaseIterable {
    case fruits      = "Fruits"
    case vegetables  = "Vegetables"
    case berries     = "Berries"

    var backgroundName: String {
        switch self {
        case .fruits:      return "fruitsBg"
        case .vegetables:  return "vegetablesBg"
        case .berries:     return "berriesBg"
        }
    }
}

enum GameMode: String, CaseIterable {
    case guessByPicture = "Guess by Picture"
    case findThePicture = "Find the Picture"
}

struct GameItem: Identifiable, Hashable {
    let id: UUID
    let name: String
    let imageName: String

    init(name: String, imageName: String) {
        self.id = UUID()
        self.name = name
        self.imageName = imageName
    }
}

enum CellState {
    case normal, correct, wrong
}

struct BingoCellModel: Identifiable {
    let id: UUID
    let item: GameItem
    var state: CellState

    init(item: GameItem) {
        self.id = UUID()
        self.item = item
        self.state = .normal
    }
}
