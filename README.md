# homebrew apps

Homebrew casks and formulas for my applications.

```
brew tap shchahrykovich/apps && brew trust shchahrykovich/apps && brew install --cask freehand-rust
```

```
brew tap shchahrykovich/apps && brew trust shchahrykovich/apps && brew install --cask rydlouka
```

| Cask | What | Source |
| --- | --- | --- |
| `freehand-rust` | Freehand Rust: the Rust port of Freehand, a coding agent, with a native window. Installs `Freehand Rust.app` and the `freehand` command. Apple Silicon, macOS 13 or newer. | [shchahrykovich/FreeHand-Rust](https://github.com/shchahrykovich/FreeHand-Rust) |
| `rydlouka` | Rydlouka: a terminal on libghostty with a workspace/session sidebar and a full control API. Installs `Rydlouka.app` and the `rydloukactl` command (Rydlouka's `agtermctl`). Apple Silicon, macOS 14 or newer. | [shchahrykovich/rydlouka](https://github.com/shchahrykovich/rydlouka) |

Homebrew loads casks only from taps you trust: `brew tap` and `brew trust` are needed once.

The casks are written by each project's release script: do not edit their version and sha256 by hand.
