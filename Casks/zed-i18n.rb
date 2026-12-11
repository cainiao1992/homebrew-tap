cask "zed-i18n" do
  arch arm: "aarch64", intel: "x86_64"

  version "1.32.0-i18n.1"
  # As of 1.15.0-i18n.2 upstream ships language-agnostic universal builds
  # ("Zed-i18n-macos-<arch>.dmg" / "zed-i18n-linux-<arch>.tar.gz") that bundle
  # all locales, so the previous per-language assets are gone.
  sha256 arm:          "2de5733dc96a6b8582502b24fadffc60017a6b441cbd5deb9c343d4c364ec8ef",
         intel:        "1a4110d295872cd8adc1be22db888887e5dda9a6f330a282ca37f7397e779dbb",
         arm64_linux:  "a82f0d84903cab160f8ec0a5772ff7de472779ea349999bcc9b825fa6583a6f4",
         x86_64_linux: "23658d85541748a2792f2c1637ed270a4455bc04d01f5b3597bd85482a097464"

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
