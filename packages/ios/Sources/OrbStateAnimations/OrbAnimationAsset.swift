import Foundation

public enum OrbAssetExtension: String, Sendable {
    case lottie
    case json
}

public enum OrbAnimationAsset {
    public static func relativePath(
        type: OrbType,
        state: OrbState,
        extension: OrbAssetExtension = .lottie
    ) -> String {
        "orbs/\(type.rawValue)/\(state.rawValue).\(`extension`.rawValue)"
    }
}
