cask "throne" do
  arch arm: "arm64", intel: "amd64"

  version "1.5.0"
  sha256 arm:   "cb70e794fd964ab70341e1ce6eada8f7e4abc0af5f4bd30188892b6555a8c0cb",
         intel: "ca28db1ba57afa78d2ad9a15548b1388536132ccbf3905c11e3259294daf2f27"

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
