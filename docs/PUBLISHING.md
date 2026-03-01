# Publishing and Release Checklist

## 1. Prepare Assets

- Fill all required files in `assets/lottie/orbs/<orb-type>/<state>.lottie`.
- Export and add README preview GIFs.

## 2. Validate

```bash
node scripts/check-assets.mjs
npm run build --workspaces --if-present
```

## 3. Tag Release

```bash
git tag v0.1.0
git push origin v0.1.0
```

## 4. Publish Packages

- Publish `@orb-state-animations/core`.
- Publish `@orb-state-animations/web`.
- Push iOS Swift Package and Android module source tags.

## 5. Update GitHub Release Notes

Include:
- Supported orb families
- Platform package versions
- Breaking changes
