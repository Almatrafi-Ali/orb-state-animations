import lottie, { type AnimationItem } from "lottie-web";
import { animationAssetPath, isLoopState, type OrbAssetExtension, type OrbState, type OrbType } from "@orb-state-animations/core";

export interface OrbPlayerOptions {
  container: HTMLElement;
  orbType: OrbType;
  state?: OrbState;
  extension?: OrbAssetExtension;
  renderer?: "svg" | "canvas" | "html";
  basePath?: string;
}

export class OrbPlayer {
  private animation: AnimationItem | null = null;
  private readonly container: HTMLElement;
  private readonly orbType: OrbType;
  private readonly extension: OrbAssetExtension;
  private readonly renderer: "svg" | "canvas" | "html";
  private readonly basePath: string;
  private state: OrbState;

  constructor(options: OrbPlayerOptions) {
    this.container = options.container;
    this.orbType = options.orbType;
    this.extension = options.extension ?? "json";
    this.renderer = options.renderer ?? "svg";
    this.basePath = options.basePath ?? "/assets/lottie";
    this.state = options.state ?? "idle";

    this.load();
  }

  setState(nextState: OrbState): void {
    if (this.state === nextState) {
      return;
    }

    this.state = nextState;
    this.load();
  }

  destroy(): void {
    this.animation?.destroy();
    this.animation = null;
  }

  private load(): void {
    this.animation?.destroy();

    const relativePath = animationAssetPath(this.orbType, this.state, this.extension);
    const fullPath = `${this.basePath.replace(/\/$/, "")}/${relativePath}`;

    this.animation = lottie.loadAnimation({
      container: this.container,
      renderer: this.renderer,
      loop: isLoopState(this.state),
      autoplay: true,
      path: fullPath
    });
  }
}
