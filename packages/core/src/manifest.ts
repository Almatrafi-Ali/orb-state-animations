import type { OrbAssetExtension, OrbRecord, OrbState, OrbType } from "./types";

export const ORB_TYPES: OrbRecord[] = [
  { id: "nebula-pulse", displayName: "Nebula Pulse" },
  { id: "ion-ring", displayName: "Ion Ring" },
  { id: "twin-wave", displayName: "Twin Wave" },
  { id: "radial-beam", displayName: "Radial Beam" },
  { id: "pulse-grid", displayName: "Pulse Grid" },
  { id: "radar-sweep", displayName: "Radar Sweep" },
  { id: "crystal-shell", displayName: "Crystal Shell" },
  { id: "helix-orbit", displayName: "Helix Orbit" },
  { id: "solar-flare", displayName: "Solar Flare" },
  { id: "glitch-core", displayName: "Glitch Core" }
];

export const ORB_STATES: OrbState[] = [
  "pre-processing",
  "idle",
  "processing",
  "success",
  "failure"
];

export function animationAssetPath(
  orbType: OrbType,
  state: OrbState,
  extension: OrbAssetExtension = "lottie"
): string {
  return `orbs/${orbType}/${state}.${extension}`;
}

export function isLoopState(state: OrbState): boolean {
  return state === "processing";
}
