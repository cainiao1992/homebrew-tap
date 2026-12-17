cask "throne" do
  arch arm: "arm64", intel: "amd64"

  version "1.4.7"
  sha256 arm:   "9f00f6c10a93bc08e850afb56d537998a5ff054f653f65d9c77e426575436e18",
         intel: "e747532a88c7c7615cc9fcc0b6e2fa5a244cd2c440c58df31e7b3551e7438d32"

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
