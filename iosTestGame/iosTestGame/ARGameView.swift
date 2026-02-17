import SwiftUI
import UIKit
import RealityKit
import ARKit

struct ARGameView: View {
    @Binding var score: Int
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            ARViewContainer(score: $score)
                .ignoresSafeArea()

            VStack {
                HStack {
                    scoreOverlay
                    Spacer()
                    dismissButton
                }
                .padding()

                Spacer()
            }
        }
    }

    private var scoreOverlay: some View {
        Text("Счёт: \(score)")
            .font(.title2)
            .fontWeight(.semibold)
            .foregroundStyle(.white)
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(.ultraThinMaterial)
            .clipShape(Capsule())
    }

    private var dismissButton: some View {
        Button {
            dismiss()
        } label: {
            Image(systemName: "xmark.circle.fill")
                .font(.title)
                .foregroundStyle(.white)
                .symbolRenderingMode(.hierarchical)
        }
        .padding(8)
        .background(.ultraThinMaterial)
        .clipShape(Circle())
    }
}

// MARK: - AR View Container (UIKit bridge for AR)

private struct ARViewContainer: UIViewRepresentable {
    @Binding var score: Int

    func makeUIView(context: Context) -> ARView {
        let arView = ARView(frame: .zero)
        #if !targetEnvironment(simulator)
        arView.session.run(ARWorldTrackingConfiguration())
        #endif
        return arView
    }

    func updateUIView(_ uiView: ARView, context: Context) {}
}

#Preview {
    ARGameView(score: .constant(0))
}
