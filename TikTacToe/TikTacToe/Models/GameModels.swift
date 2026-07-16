import Foundation

enum Player: String, CaseIterable, Equatable {
    case x = "X"
    case o = "O"

    var opponent: Player {
        self == .x ? .o : .x
    }

    var symbolName: String {
        self == .x ? "xmark" : "circle"
    }
}

enum GameMode: String, CaseIterable, Identifiable {
    case twoPlayer = "Two Players"
    case vsComputer = "vs Computer"

    var id: String { rawValue }
}

enum Difficulty: String, CaseIterable, Identifiable {
    case easy = "Easy"
    case medium = "Medium"
    case hard = "Hard"

    var id: String { rawValue }
}

enum GameStatus: Equatable {
    case playing
    case won(Player)
    case draw
}

struct Score: Equatable {
    var xWins: Int = 0
    var oWins: Int = 0
    var draws: Int = 0
}
