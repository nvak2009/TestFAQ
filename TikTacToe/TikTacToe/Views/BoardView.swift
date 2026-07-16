import SwiftUI

struct BoardView: View {
    @Bindable var viewModel: GameViewModel

    private let columns = Array(repeating: GridItem(.flexible(), spacing: 12), count: 3)

    var body: some View {
        LazyVGrid(columns: columns, spacing: 12) {
            ForEach(0..<9, id: \.self) { index in
                CellView(
                    player: viewModel.board[index],
                    isWinning: viewModel.winningLine?.contains(index) ?? false,
                    isDisabled: viewModel.isGameOver || viewModel.isComputerThinking || viewModel.board[index] != nil
                ) {
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.7)) {
                        viewModel.cellTapped(at: index)
                    }
                }
                .aspectRatio(1, contentMode: .fit)
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .fill(.white.opacity(0.06))
                .overlay(
                    RoundedRectangle(cornerRadius: 28, style: .continuous)
                        .strokeBorder(.white.opacity(0.1), lineWidth: 1)
                )
        )
        .accessibilityElement(children: .contain)
        .accessibilityLabel("Tic Tac Toe board")
    }
}

private struct CellView: View {
    let player: Player?
    let isWinning: Bool
    let isDisabled: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            ZStack {
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(cellBackground)
                    .overlay(
                        RoundedRectangle(cornerRadius: 18, style: .continuous)
                            .strokeBorder(borderColor, lineWidth: isWinning ? 2.5 : 1)
                    )

                if let player {
                    Image(systemName: player.symbolName)
                        .font(.system(size: 40, weight: .bold))
                        .foregroundStyle(symbolColor(for: player))
                        .symbolEffect(.bounce, value: player)
                        .transition(.scale.combined(with: .opacity))
                }
            }
        }
        .buttonStyle(.plain)
        .disabled(isDisabled)
        .accessibilityLabel(accessibilityText)
        .accessibilityAddTraits(player == nil && !isDisabled ? .isButton : [])
        .sensoryFeedback(.selection, trigger: player != nil)
    }

    private var cellBackground: Color {
        if isWinning {
            return Color.teal.opacity(0.28)
        }
        return Color.white.opacity(0.05)
    }

    private var borderColor: Color {
        if isWinning {
            return Color.cyan.opacity(0.8)
        }
        return Color.white.opacity(0.12)
    }

    private func symbolColor(for player: Player) -> Color {
        switch player {
        case .x:
            return Color(red: 0.45, green: 0.92, blue: 0.95)
        case .o:
            return Color(red: 1.0, green: 0.58, blue: 0.38)
        }
    }

    private var accessibilityText: String {
        if let player {
            return "Cell marked \(player.rawValue)"
        }
        return "Empty cell"
    }
}
