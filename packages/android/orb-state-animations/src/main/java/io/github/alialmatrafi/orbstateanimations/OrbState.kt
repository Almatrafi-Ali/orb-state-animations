package io.github.alialmatrafi.orbstateanimations

enum class OrbState(val id: String, val isLoopState: Boolean) {
    PRE_PROCESSING("pre-processing", false),
    IDLE("idle", false),
    PROCESSING("processing", true),
    SUCCESS("success", false),
    FAILURE("failure", false)
}
