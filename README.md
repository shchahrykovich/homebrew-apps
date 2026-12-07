# homebrew apps

Homebrew casks and formulas for my applications.

```
brew tap shchahrykovich/apps && brew trust shchahrykovich/apps && brew install --cask freehand-rust
```

| Cask | What | Source |
| --- | --- | --- |
| `freehand-rust` | Freehand Rust: the Rust port of Freehand, a coding agent, with a native window. Installs `Freehand Rust.app` and the `freehand` command. Apple Silicon, macOS 13 or newer. | [shchahrykovich/FreeHand-Rust](https://github.com/shchahrykovich/FreeHand-Rust) |

Homebrew loads casks only from taps you trust: `brew tap` and `brew trust` are needed once.

The casks are written by each project's release script: do not edit their version and sha256 by hand.
