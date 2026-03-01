# Asset Pipeline

## Recommended Source of Truth

Use Lottie files (`.lottie` or `.json`) as canonical animation assets.

## Export Targets

1. Runtime assets: `.lottie` or `.json`
2. README animation previews: `.gif`
3. Documentation stills: `.svg` or `.png`

## Why GIF for README

GitHub README rendering is reliable for GIF previews, while animated SVG support is limited and often sanitized.

## Suggested Workflow

1. Author/update animation in your design tool.
2. Export Lottie runtime asset.
3. Render a short MP4 preview from the Lottie timeline.
4. Convert MP4 to GIF (`ffmpeg`).
5. Commit both runtime asset and preview.

## Validation

Use `scripts/check-assets.mjs` to verify all expected orb/state files exist and follow naming rules.
