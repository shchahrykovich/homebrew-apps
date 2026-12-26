# Source of the Homebrew cask for Freehand Rust. scripts/publish.sh writes the version and sha256 of each release
# into it and copies it to shchahrykovich/homebrew-apps as Casks/freehand-rust.rb.
cask "freehand-rust" do
  version "0.1.6-r5"
  sha256 "dd539d76fc17de0f55e28e6ca6e8ee2d274bb85b70596a71a5bb7551066217c5"

  url "https://github.com/shchahrykovich/FreeHand-Rust/releases/download/v#{version}/freehand-rust-#{version}.dmg"
  name "Freehand Rust"
  desc "Rust port of Freehand, a coding agent with one bash tool, with a native window"
  homepage "https://github.com/shchahrykovich/FreeHand-Rust"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-r\d+)?)$/i)
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Freehand Rust.app"
  binary "#{appdir}/Freehand Rust.app/Contents/MacOS/freehand", target: "freehand"

  # The app is Developer ID signed, notarized and stapled. Gatekeeper still asks to confirm the first launch while
  # Homebrew's quarantine attribute is on the bundle, so it is removed from the staged copy, before the move to
  # /Applications. A failure only costs that question, so it warns.
  preflight_steps do
    run "/bin/sh",
        args: [
          "-c",
          'err=$(/usr/bin/xattr -dr com.apple.quarantine "$1" 2>&1 >/dev/null) || ' \
          'echo "Warning: could not remove quarantine from $1 ($(printf "%s\n" "$err" | head -n 1)); ' \
          'macOS may ask to confirm the first launch" >&2',
          "sh",
          "{{staged_path}}/Freehand Rust.app",
        ]
  end

  # ~/.freehand is left: the Python Freehand keeps its sessions, settings and sign-in there too.
  zap trash: "~/Library/Saved Application State/io.github.shchahrykovich.freehand-rust.savedState"
end
