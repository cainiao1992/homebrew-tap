cask "thinkterm" do
  arch arm: "arm64", intel: "x86_64"

  version "0.7.2"
  sha256 arm:   "2a110e1fbaf9a86f9d39423d7ac1f6c74e244618788dfed18b09d5af471ed06b",
         intel: "946f56a579d997636577df7f6bc9a000ff8681778e0644b6a79f201c28643680"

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
