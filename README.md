# Orb State Animations

Cross-platform orb animations for AI product states.

This repository provides a **Lottie-first** animation library designed around the same five lifecycle states used in AI products:
- `pre-processing`
- `idle`
- `processing`
- `success`
- `failure`

The goal is one shared animation language across **iOS**, **Android**, and **Web**.

## Current Status

- Repository and package scaffolds are ready.
- Orb/state API contracts are ready.
- Final production Lottie assets are expected under `assets/lottie/orbs/...`.

## Platform Packages

- `packages/ios`: Swift Package for SwiftUI/UIKit apps
- `packages/android`: Android library module for Compose apps
- `packages/web`: TypeScript package for web apps (Lottie Web)
- `packages/core`: Shared orb/state types and naming conventions

## Repository Layout

```text
assets/
  lottie/
  previews/
docs/
examples/
  ios-swiftui-demo/
packages/
  core/
  ios/
  android/
  web/
scripts/
```

## Quick Start

### iOS (Swift Package)

```swift
import OrbStateAnimations

OrbAnimationView(type: .solarFlare, state: .processing)
    .frame(width: 140, height: 140)
```

### Android (Jetpack Compose)

```kotlin
OrbAnimation(
    orbType = OrbType.SOLAR_FLARE,
    state = OrbState.PROCESSING
)
```

### Web (TypeScript)

```ts
import { OrbPlayer } from "@orb-state-animations/web";

const player = new OrbPlayer({
  container: document.getElementById("orb")!,
  orbType: "solar-flare",
  state: "processing",
  basePath: "/assets/lottie"
});

player.setState("success");
```

## Asset Naming Convention

Each asset follows the same naming rule:

```text
orbs/<orb-type>/<state>.<ext>
```

Example:

```text
orbs/solar-flare/processing.lottie
orbs/solar-flare/success.lottie
```

The source registry is stored in [`assets/lottie/manifest.json`](assets/lottie/manifest.json).

## README Previews (GIF/SVG)

- Use GIF for animated previews in GitHub README.
- Use static SVG or PNG for per-frame visuals.
- See [`docs/ASSET_PIPELINE.md`](docs/ASSET_PIPELINE.md) for the recommended export pipeline.

## Development

```bash
npm install
npm run build --workspaces --if-present
```

## Roadmap

See [`docs/ROADMAP.md`](docs/ROADMAP.md).

## License

MIT. See [`LICENSE`](LICENSE).
