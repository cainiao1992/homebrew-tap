cask "zed-i18n" do
  arch arm: "aarch64", intel: "x86_64"

  version "1.29.3-i18n.1"
  # As of 1.15.0-i18n.2 upstream ships language-agnostic universal builds
  # ("Zed-i18n-macos-<arch>.dmg" / "zed-i18n-linux-<arch>.tar.gz") that bundle
  # all locales, so the previous per-language assets are gone.
  sha256 arm:          "7ff5f3f186bd5c270376d6779840f67446dc97b73c11713ff64d8cb6a1c00ee8",
         intel:        "6f029c85242c3b9fbe15170300b13b7e057994a6e5fbe59227120e605d1f4297",
         arm64_linux:  "dae121e5a7deeb26833049793212e5f95917329e51568839ba3399108975d656",
         x86_64_linux: "cb5b4d574f1559a9b54018220f23959447cbf41f918f80f0c1f74648152735e1"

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
