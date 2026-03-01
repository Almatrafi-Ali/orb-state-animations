# @orb-state-animations/web

Web package for loading state-driven orb Lottie animations.

## Usage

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
