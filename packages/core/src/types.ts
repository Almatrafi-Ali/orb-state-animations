export type OrbType =
  | "nebula-pulse"
  | "ion-ring"
  | "twin-wave"
  | "radial-beam"
  | "pulse-grid"
  | "radar-sweep"
  | "crystal-shell"
  | "helix-orbit"
  | "solar-flare"
  | "glitch-core";

export type OrbState =
  | "pre-processing"
  | "idle"
  | "processing"
  | "success"
  | "failure";

export type OrbAssetExtension = "lottie" | "json";

export interface OrbRecord {
  id: OrbType;
  displayName: string;
}
