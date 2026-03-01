package io.github.alialmatrafi.orbstateanimations

object OrbAnimationAsset {
    fun relativePath(type: OrbType, state: OrbState, extension: String = "json"): String {
        return "orbs/${type.id}/${state.id}.$extension"
    }
}
