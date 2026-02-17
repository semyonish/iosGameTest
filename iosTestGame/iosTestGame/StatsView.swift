import SwiftUI

struct StatsView: View {
    let score: Int

    var body: some View {
        VStack(spacing: 20) {
            Text("Статистика")
                .font(.largeTitle)
                .fontWeight(.bold)

            scoreCard
        }
        .padding()
        .navigationBarTitleDisplayMode(.inline)
    }

    private var scoreCard: some View {
        VStack(spacing: 12) {
            Text("Текущий счёт")
                .font(.headline)
                .foregroundStyle(.secondary)

            Text("\(score)")
                .font(.system(size: 48, weight: .bold, design: .rounded))
                .foregroundStyle(.blue)
        }
        .frame(maxWidth: .infinity)
        .padding(32)
        .background(Color(.systemGray6))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

#Preview {
    NavigationStack {
        StatsView(score: 42)
    }
}
