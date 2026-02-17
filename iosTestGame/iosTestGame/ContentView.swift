import SwiftUI
import RealityKit

// MARK: - Constants

private enum GameStrings {
    static let title = "VR Игра: Ловец объектов"
    static let scoreLabel = "Счет"
    static let startGame = "Начать игру"
    static let statistics = "Статистика"
}

private enum Layout {
    static let mainSpacing: CGFloat = 30
    static let padding: CGFloat = 24
}

// MARK: - ContentView

struct ContentView: View {
    @State private var score = 0
    @State private var isARViewPresented = false

    var body: some View {
        NavigationStack {
            mainContent
                .padding(Layout.padding)
                .sheet(isPresented: $isARViewPresented) {
                    ARGameView(score: $score)
                }
        }
    }

    private var mainContent: some View {
        VStack(spacing: Layout.mainSpacing) {
            titleHeader
            scoreSection
            startGameButton
            statisticsLink
        }
    }

    private var titleHeader: some View {
        Text(GameStrings.title)
            .font(.largeTitle)
            .fontWeight(.bold)
            .multilineTextAlignment(.center)
    }

    private var scoreSection: some View {
        HStack(spacing: 8) {
            Text(GameStrings.scoreLabel + ":")
            Text("\(score)")
                .fontWeight(.semibold)
                .foregroundStyle(.blue)
        }
        .font(.title2)
    }

    private var startGameButton: some View {
        Button(GameStrings.startGame) {
            isARViewPresented = true
        }
        .buttonStyle(GameButtonStyle())
    }

    private var statisticsLink: some View {
        NavigationLink(GameStrings.statistics) {
            StatsView(score: score)
        }
        .buttonStyle(GameButtonStyle())
    }
}

// MARK: - GameButtonStyle

struct GameButtonStyle: ButtonStyle {
    private let pressedScale: CGFloat = 0.95

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .foregroundStyle(.white)
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.blue)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .scaleEffect(configuration.isPressed ? pressedScale : 1.0)
            .animation(.easeInOut(duration: 0.15), value: configuration.isPressed)
    }
}

#Preview {
    ContentView()
}
