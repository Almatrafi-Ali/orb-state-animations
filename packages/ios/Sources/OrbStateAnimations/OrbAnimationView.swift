import SwiftUI

#if canImport(Lottie)
import Lottie

public struct OrbAnimationView: UIViewRepresentable {
    public let type: OrbType
    public let state: OrbState

    private let loopMode: LottieLoopMode?
    private let animationSource: (OrbType, OrbState) -> LottieAnimation?

    public init(
        type: OrbType,
        state: OrbState,
        loopMode: LottieLoopMode? = nil,
        animationSource: @escaping (OrbType, OrbState) -> LottieAnimation? = OrbAnimationView.defaultAnimationSource
    ) {
        self.type = type
        self.state = state
        self.loopMode = loopMode
        self.animationSource = animationSource
    }

    public func makeUIView(context: Context) -> LottieAnimationView {
        let view = LottieAnimationView()
        view.contentMode = .scaleAspectFit
        view.backgroundBehavior = .pauseAndRestore
        return view
    }

    public func updateUIView(_ view: LottieAnimationView, context: Context) {
        let id = "\(type.rawValue)-\(state.rawValue)"
        if view.accessibilityIdentifier == id {
            return
        }

        view.accessibilityIdentifier = id
        view.animation = animationSource(type, state)
        view.loopMode = loopMode ?? (state.isLoopState ? .loop : .playOnce)
        view.play()
    }

    private static func defaultAnimationSource(type: OrbType, state: OrbState) -> LottieAnimation? {
        if let url = Bundle.main.url(
            forResource: state.rawValue,
            withExtension: "json",
            subdirectory: "orbs/\(type.rawValue)"
        ) {
            return LottieAnimation.filepath(url.path)
        }

        return nil
    }
}

#else

public struct OrbAnimationView: View {
    public let type: OrbType
    public let state: OrbState

    public init(type: OrbType, state: OrbState) {
        self.type = type
        self.state = state
    }

    public var body: some View {
        Circle()
            .fill(colorForState)
            .overlay(Circle().stroke(Color.white.opacity(0.32), lineWidth: 1.5))
            .frame(width: 140, height: 140)
            .overlay(
                Text(state.rawValue)
                    .font(.system(size: 11, weight: .medium, design: .rounded))
                    .foregroundStyle(.white)
            )
    }

    private var colorForState: Color {
        switch state {
        case .preProcessing:
            return Color.blue.opacity(0.7)
        case .idle:
            return Color.cyan.opacity(0.75)
        case .processing:
            return Color.indigo.opacity(0.8)
        case .success:
            return Color.green.opacity(0.8)
        case .failure:
            return Color(red: 0.80, green: 0.37, blue: 0.40)
        }
    }
}

#endif
