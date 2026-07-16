import Foundation
import Observation

@Observable
final class GameViewModel {
    private(set) var board: [Player?] = Array(repeating: nil, count: 9)
    private(set) var currentPlayer: Player = .x
    private(set) var status: GameStatus = .playing
    private(set) var winningLine: [Int]?
    private(set) var score = Score()
    private(set) var isComputerThinking = false

    var mode: GameMode = .vsComputer {
        didSet {
            if oldValue != mode {
                resetBoard(keepScore: false)
            }
        }
    }

    var difficulty: Difficulty = .medium
    var humanPlaysAs: Player = .x

    private let winPatterns: [[Int]] = [
        [0, 1, 2], [3, 4, 5], [6, 7, 8],
        [0, 3, 6], [1, 4, 7], [2, 5, 8],
        [0, 4, 8], [2, 4, 6]
    ]

    var statusMessage: String {
        switch status {
        case .playing:
            if mode == .vsComputer && currentPlayer != humanPlaysAs {
                return "Computer is thinking…"
            }
            return "\(currentPlayer.rawValue)’s turn"
        case .won(let player):
            if mode == .vsComputer {
                return player == humanPlaysAs ? "You win!" : "Computer wins!"
            }
            return "\(player.rawValue) wins!"
        case .draw:
            return "It’s a draw"
        }
    }

    var isGameOver: Bool {
        if case .playing = status { return false }
        return true
    }

    func cellTapped(at index: Int) {
        guard status == .playing,
              board[index] == nil,
              !isComputerThinking else { return }

        if mode == .vsComputer && currentPlayer != humanPlaysAs {
            return
        }

        place(currentPlayer, at: index)
        evaluateAfterMove()

        if mode == .vsComputer, case .playing = status {
            scheduleComputerMove()
        }
    }

    func resetBoard(keepScore: Bool = true) {
        board = Array(repeating: nil, count: 9)
        currentPlayer = .x
        status = .playing
        winningLine = nil
        isComputerThinking = false

        if !keepScore {
            score = Score()
        }

        if mode == .vsComputer, humanPlaysAs == .o, case .playing = status {
            scheduleComputerMove()
        }
    }

    func resetScore() {
        score = Score()
    }

    // MARK: - Private

    private func place(_ player: Player, at index: Int) {
        board[index] = player
    }

    private func evaluateAfterMove() {
        if let line = winningLine(for: currentPlayer) {
            winningLine = line
            status = .won(currentPlayer)
            updateScore(for: .won(currentPlayer))
            return
        }

        if board.allSatisfy({ $0 != nil }) {
            status = .draw
            updateScore(for: .draw)
            return
        }

        currentPlayer = currentPlayer.opponent
    }

    private func updateScore(for result: GameStatus) {
        switch result {
        case .won(let player):
            if player == .x {
                score.xWins += 1
            } else {
                score.oWins += 1
            }
        case .draw:
            score.draws += 1
        case .playing:
            break
        }
    }

    private func winningLine(for player: Player) -> [Int]? {
        winPatterns.first { pattern in
            pattern.allSatisfy { board[$0] == player }
        }
    }

    private func scheduleComputerMove() {
        isComputerThinking = true
        let delay = Double.random(in: 0.35...0.7)
        DispatchQueue.main.asyncAfter(deadline: .now() + delay) { [weak self] in
            self?.makeComputerMove()
        }
    }

    private func makeComputerMove() {
        guard mode == .vsComputer,
              case .playing = status,
              currentPlayer != humanPlaysAs else {
            isComputerThinking = false
            return
        }

        let computer = humanPlaysAs.opponent
        guard let index = bestMove(for: computer, difficulty: difficulty) else {
            isComputerThinking = false
            return
        }

        place(computer, at: index)
        isComputerThinking = false
        evaluateAfterMove()
    }

    private func bestMove(for player: Player, difficulty: Difficulty) -> Int? {
        let empty = board.indices.filter { board[$0] == nil }
        guard !empty.isEmpty else { return nil }

        switch difficulty {
        case .easy:
            return empty.randomElement()
        case .medium:
            if Bool.random() {
                return strategicMove(for: player) ?? empty.randomElement()
            }
            return empty.randomElement()
        case .hard:
            return strategicMove(for: player) ?? empty.randomElement()
        }
    }

    private func strategicMove(for player: Player) -> Int? {
        if let win = findWinningMove(for: player) { return win }
        if let block = findWinningMove(for: player.opponent) { return block }
        if board[4] == nil { return 4 }

        let corners = [0, 2, 6, 8].filter { board[$0] == nil }
        if let corner = corners.randomElement() { return corner }

        let sides = [1, 3, 5, 7].filter { board[$0] == nil }
        return sides.randomElement()
    }

    private func findWinningMove(for player: Player) -> Int? {
        for pattern in winPatterns {
            let values = pattern.map { board[$0] }
            let owned = values.filter { $0 == player }.count
            let emptyIndexes = pattern.filter { board[$0] == nil }
            if owned == 2, emptyIndexes.count == 1 {
                return emptyIndexes[0]
            }
        }
        return nil
    }
}
