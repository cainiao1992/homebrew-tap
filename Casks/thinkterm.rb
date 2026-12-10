cask "thinkterm" do
  arch arm: "arm64", intel: "x86_64"

  version "0.7.0"
  sha256 arm:   "e7063e18e0315b6c3471ec61b858ff4a4ae5c699eae523bed14b4019701c1682",
         intel: "0be49efd2fb17c17306af7327012cdbcd605faccd82dced4d6328166bae180ca"

  url "https://github.com/RoversX/ThinkTerm/releases/download/#{version}/ThinkTerm-macos-#{arch}-#{version}.zip"
  name "ThinkTerm"
  desc "Workspace-first terminal"
  homepage "https://closex.org/thinkterm/"

  livecheck do
    url "https://github.com/RoversX/ThinkTerm"
    strategy :github_latest
  end

  # The app checks GitHub releases and updates itself.
  auto_updates true
  conflicts_with cask: [
    "wezterm",
    "wezterm@nightly",
  ]
  depends_on macos: :sonoma

  app "ThinkTerm-macos-#{arch}-#{version}/ThinkTerm.app"
  binary "#{appdir}/ThinkTerm.app/Contents/MacOS/thinkterm"
  binary "#{appdir}/ThinkTerm.app/Contents/MacOS/wezterm"
  binary "#{appdir}/ThinkTerm.app/Contents/MacOS/thinkterm-gui"
  binary "#{appdir}/ThinkTerm.app/Contents/MacOS/thinkterm-mux-server"
  binary "#{appdir}/ThinkTerm.app/Contents/MacOS/strip-ansi-escapes"

  # Homebrew quarantines the copy in /Applications; strip it so Gatekeeper
  # does not block the first launch.
  postflight_steps do
    run "xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/ThinkTerm.app"]
  end

  # Paths appeared after a real launch, except the saved-state entry, which
  # comes from upstream's cask and is only created when window state is saved.
  zap trash: [
    "~/.config/thinkterm",
    "~/.local/share/thinkterm",
    "~/Library/Application Support/ThinkTerm",
    "~/Library/Caches/thinkterm",
    "~/Library/Preferences/com.roversx.thinkterm.plist",
    "~/Library/Saved Application State/com.roversx.thinkterm.savedState",
  ]
end
