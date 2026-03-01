# OrbStateAnimations (iOS)

Swift Package for using orb state animations in SwiftUI/UIKit.

## API

```swift
import OrbStateAnimations

OrbAnimationView(type: .solarFlare, state: .processing)
```

## Notes

- If `Lottie` is available in the host app, the view plays real Lottie files.
- Without `Lottie`, a fallback visual placeholder is rendered.
