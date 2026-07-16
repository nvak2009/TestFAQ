import Foundation

enum GameLogic {
    static let winPatterns: [[Int]] = [
        [0, 1, 2], [3, 4, 5], [6, 7, 8],
        [0, 3, 6], [1, 4, 7], [2, 5, 8],
        [0, 4, 8], [2, 4, 6]
    ]

    static func winner(on board: [Player?]) -> (player: Player, line: [Int])? {
        for pattern in winPatterns {
            if let first = board[pattern[0]],
               pattern.allSatisfy({ board[$0] == first }) {
                return (first, pattern)
            }
        }
        return nil
    }

    static func isDraw(on board: [Player?]) -> Bool {
        board.allSatisfy { $0 != nil } && winner(on: board) == nil
    }
}
