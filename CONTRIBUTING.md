# Contributing

Thanks for contributing.

## Development Setup

1. Clone the repository.
2. Install Node dependencies:

```bash
npm install
```

3. Build workspace packages:

```bash
npm run build --workspaces --if-present
```

## Pull Request Guidelines

1. Keep changes scoped to one concern.
2. Update docs for public API or behavior changes.
3. Add or update examples where relevant.
4. Use clear commit messages.

## Asset Contribution Rules

1. Follow the orb/state naming in `assets/lottie/manifest.json`.
2. Keep state transitions semantically consistent:
   - `processing`: loop-friendly
   - `success`: one-shot completion
   - `failure`: one-shot error state
3. Export preview GIFs for README when adding a new orb family.
