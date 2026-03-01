import Foundation

public enum OrbType: String, CaseIterable, Sendable {
    case nebulaPulse = "nebula-pulse"
    case ionRing = "ion-ring"
    case twinWave = "twin-wave"
    case radialBeam = "radial-beam"
    case pulseGrid = "pulse-grid"
    case radarSweep = "radar-sweep"
    case crystalShell = "crystal-shell"
    case helixOrbit = "helix-orbit"
    case solarFlare = "solar-flare"
    case glitchCore = "glitch-core"
}
