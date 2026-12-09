cask "throne" do
  arch arm: "arm64", intel: "amd64"

  version "1.4.6"
  sha256 arm:   "6d2c36ca90951570cbea7075a68453ac43523555c10d3bac0ec4c2f2a4c98c55",
         intel: "27f7193152ea66e9a733711e59e0a53fbb5bb896c289a143df88548f00a9455a"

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
