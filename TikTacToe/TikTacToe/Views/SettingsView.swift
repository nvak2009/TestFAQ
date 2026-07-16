import SwiftUI

struct SettingsView: View {
    @Bindable var viewModel: GameViewModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            Form {
                Section("Game Mode") {
                    Picker("Mode", selection: $viewModel.mode) {
                        ForEach(GameMode.allCases) { mode in
                            Text(mode.rawValue).tag(mode)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                if viewModel.mode == .vsComputer {
                    Section("Computer") {
                        Picker("Difficulty", selection: $viewModel.difficulty) {
                            ForEach(Difficulty.allCases) { level in
                                Text(level.rawValue).tag(level)
                            }
                        }

                        Picker("You play as", selection: Binding(
                            get: { viewModel.humanPlaysAs },
                            set: { newValue in
                                viewModel.humanPlaysAs = newValue
                                viewModel.resetBoard(keepScore: true)
                            }
                        )) {
                            Text("X (goes first)").tag(Player.x)
                            Text("O (goes second)").tag(Player.o)
                        }
                    }
                }

                Section("Score") {
                    Button("Reset Score", role: .destructive) {
                        viewModel.resetScore()
                    }
                }

                Section {
                    Button("Start Fresh Game") {
                        viewModel.resetBoard(keepScore: false)
                        dismiss()
                    }
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}

#Preview {
    SettingsView(viewModel: GameViewModel())
}
