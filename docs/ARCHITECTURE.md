# Architecture

## Objective

Provide a consistent orb animation API for AI state transitions across iOS, Android, and Web.

## Model

Every animation is represented by:
- Orb Type (10 visual families)
- Orb State (`pre-processing`, `idle`, `processing`, `success`, `failure`)

## Lottie-First Strategy

- Author once as Lottie assets.
- Reuse the same assets across platform runtimes.
- Keep platform wrappers minimal and predictable.

## Package Responsibilities

- `core`: state/type contracts and shared naming logic.
- `ios`: Swift API and Lottie wrapper view.
- `android`: Compose API and Lottie wrapper composable.
- `web`: TypeScript player wrapper over `lottie-web`.
