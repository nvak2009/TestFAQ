import SwiftUI

struct ContentView: View {
    @State private var viewModel = GameViewModel()
    @State private var showSettings = false

    var body: some View {
        ZStack {
            background

            VStack(spacing: 28) {
                header
                scoreboard
                statusBanner
                BoardView(viewModel: viewModel)
                controls
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 16)
        }
        .sheet(isPresented: $showSettings) {
            SettingsView(viewModel: viewModel)
                .presentationDetents([.medium])
        }
    }

    private var background: some View {
        LinearGradient(
            colors: [
                Color(red: 0.07, green: 0.12, blue: 0.18),
                Color(red: 0.10, green: 0.22, blue: 0.28),
                Color(red: 0.06, green: 0.16, blue: 0.20)
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
        .overlay {
            GeometryReader { geo in
                Circle()
                    .fill(Color.teal.opacity(0.12))
                    .frame(width: geo.size.width * 0.7)
                    .blur(radius: 60)
                    .offset(x: -40, y: -80)
                Circle()
                    .fill(Color.cyan.opacity(0.08))
                    .frame(width: geo.size.width * 0.6)
                    .blur(radius: 50)
                    .offset(x: geo.size.width * 0.4, y: geo.size.height * 0.55)
            }
            .ignoresSafeArea()
        }
    }

    private var header: some View {
        VStack(spacing: 6) {
            Text("TikTacToe")
                .font(.system(size: 36, weight: .bold, design: .rounded))
                .foregroundStyle(
                    LinearGradient(
                        colors: [.white, Color.cyan.opacity(0.9)],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )

            Text(viewModel.mode == .vsComputer ? "Beat the computer" : "Pass & play")
                .font(.subheadline.weight(.medium))
                .foregroundStyle(.white.opacity(0.65))
        }
        .accessibilityElement(children: .combine)
    }

    private var scoreboard: some View {
        HStack(spacing: 12) {
            ScorePill(
                title: viewModel.mode == .vsComputer && viewModel.humanPlaysAs == .x ? "You" : "X",
                value: viewModel.score.xWins,
                accent: Color(red: 0.35, green: 0.85, blue: 0.95)
            )
            ScorePill(title: "Draws", value: viewModel.score.draws, accent: .white.opacity(0.7))
            ScorePill(
                title: viewModel.mode == .vsComputer && viewModel.humanPlaysAs == .o ? "You" : (viewModel.mode == .vsComputer ? "CPU" : "O"),
                value: viewModel.score.oWins,
                accent: Color(red: 1.0, green: 0.55, blue: 0.35)
            )
        }
    }

    private var statusBanner: some View {
        Text(viewModel.statusMessage)
            .font(.title3.weight(.semibold))
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(.white.opacity(0.08))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .strokeBorder(.white.opacity(0.12), lineWidth: 1)
                    )
            )
            .animation(.easeInOut(duration: 0.25), value: viewModel.statusMessage)
            .accessibilityAddTraits(.updatesFrequently)
    }

    private var controls: some View {
        HStack(spacing: 12) {
            Button {
                viewModel.resetBoard(keepScore: true)
            } label: {
                Label(viewModel.isGameOver ? "Play Again" : "New Round", systemImage: "arrow.counterclockwise")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
            }
            .buttonStyle(PrimaryButtonStyle())

            Button {
                showSettings = true
            } label: {
                Image(systemName: "slider.horizontal.3")
                    .font(.title3.weight(.semibold))
                    .frame(width: 56, height: 56)
            }
            .buttonStyle(SecondaryButtonStyle())
            .accessibilityLabel("Settings")
        }
    }
}

private struct ScorePill: View {
    let title: String
    let value: Int
    let accent: Color

    var body: some View {
        VStack(spacing: 4) {
            Text(title.uppercased())
                .font(.caption2.weight(.bold))
                .tracking(0.8)
                .foregroundStyle(accent.opacity(0.85))
            Text("\(value)")
                .font(.title2.weight(.bold).monospacedDigit())
                .foregroundStyle(.white)
                .contentTransition(.numericText())
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(.white.opacity(0.06))
        )
        .animation(.snappy, value: value)
    }
}

private struct PrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .foregroundStyle(Color(red: 0.05, green: 0.12, blue: 0.16))
            .background(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color(red: 0.45, green: 0.92, blue: 0.85),
                                Color(red: 0.30, green: 0.78, blue: 0.95)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            )
            .scaleEffect(configuration.isPressed ? 0.97 : 1)
            .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
    }
}

private struct SecondaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .foregroundStyle(.white)
            .background(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(.white.opacity(0.1))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .strokeBorder(.white.opacity(0.18), lineWidth: 1)
                    )
            )
            .scaleEffect(configuration.isPressed ? 0.95 : 1)
            .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
    }
}

#Preview {
    ContentView()
}
