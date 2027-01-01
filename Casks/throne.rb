cask "throne" do
  arch arm: "arm64", intel: "amd64"

  version "1.5.1"
  sha256 arm:   "9c0d7ecf67ee9b5f9f6d389c7a27aa293629b2bcab9881b7d3a88cc24c832371",
         intel: "b39e8d63e504276eac6dabb21f61aa2e1dcac1a694d4f551978d50e46f65cfaf"

  url "https://github.com/throneproj/Throne/releases/download/#{version}/Throne-#{version}-macos-#{arch}.zip"
  name "Throne"
  desc "Cross-platform GUI proxy utility powered by sing-box"
  homepage "https://throneproj.github.io/"

  livecheck do
    url "https://github.com/throneproj/Throne/releases"
    strategy :github_latest
  end

  # The upstream app's Info.plist declares macOS 14.0 as the minimum version.
  depends_on macos: :sonoma

  # The release zip nests the bundle under a "Throne/" directory.
  app "Throne/Throne.app"

  # The upstream release is ad-hoc signed; without removing the Homebrew
  # quarantine attribute macOS reports the bundle as "damaged".
  postflight_steps do
    run "xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Throne.app"]
  end

  zap trash: [
    "~/Library/Application Support/moe.Throne.macosx",
    "~/Library/Caches/moe.Throne.macosx",
    "~/Library/Logs/moe.Throne.macosx",
    "~/Library/Preferences/moe.Throne.macosx.plist",
    "~/Library/Saved Application State/moe.Throne.macosx.savedState",
  ]
end
