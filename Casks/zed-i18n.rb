cask "zed-i18n" do
  arch arm: "aarch64", intel: "x86_64"

  version "1.33.0-i18n.1"
  # As of 1.15.0-i18n.2 upstream ships language-agnostic universal builds
  # ("Zed-i18n-macos-<arch>.dmg" / "zed-i18n-linux-<arch>.tar.gz") that bundle
  # all locales, so the previous per-language assets are gone.
  sha256 arm:          "007089a32cf227af69f418b86a0dee51c2cd72b5a9725941e163ae274c3f19af",
         intel:        "ee1c90441e3b0b7f841d463199227ad23918c5159fcf303fce59b72353dcbe0c",
         arm64_linux:  "92b1e704827a3974cffe6708c0a8b650f60613e79d6681f30c963cd84f7ce4eb",
         x86_64_linux: "09fe44b650f6038a20bca06b811a53f0f8598c5e516cfc4db4ac4cf0a399ec71"

  on_macos do
    url "https://github.com/LI-NA/zed-i18n/releases/download/v#{version}/Zed-i18n-macos-#{arch}.dmg"

    # The DMG ships as "Zed i18n.app"; install it as "Zed.app" for consistency
    # with the official Zed installation so Spotlight and integrations find it.
    app "Zed i18n.app", target: "Zed.app"
    binary "#{appdir}/Zed.app/Contents/MacOS/cli", target: "zed"

    # Upstream ships the app ad-hoc signed; without removing the Homebrew
    # quarantine attribute macOS reports the bundle as "damaged".
    postflight_steps do
      run "xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Zed.app"]
    end

    zap trash: [
      "~/Library/Application Support/Zed",
      "~/Library/Caches/Zed",
      "~/Library/Logs/Zed",
      "~/Library/Preferences/dev.zed-i18n.Zed.plist",
      "~/Library/Saved Application State/dev.zed-i18n.Zed.savedState",
    ]
  end
  on_linux do
    url "https://github.com/LI-NA/zed-i18n/releases/download/v#{version}/zed-i18n-linux-#{arch}.tar.gz"

    binary "zed.app/bin/zed", target: "zed"
  end

  name "Zed"
  desc "Localized build of the Zed editor"
  homepage "https://github.com/LI-NA/zed-i18n"

  livecheck do
    url :homepage
    strategy :github_latest
    regex(/v?(\d+\.\d+\.\d+-i18n\.\d+)/i)
  end
end
