cask "zed-i18n" do
  arch arm: "aarch64", intel: "x86_64"

  version "1.31.0-i18n.1"
  # As of 1.15.0-i18n.2 upstream ships language-agnostic universal builds
  # ("Zed-i18n-macos-<arch>.dmg" / "zed-i18n-linux-<arch>.tar.gz") that bundle
  # all locales, so the previous per-language assets are gone.
  sha256 arm:          "4163bfa50591a7f95b06b47a1c425be406202903df66d7c91721beb47b886cac",
         intel:        "05c37eff216f4638b243fa2b6e7d95584824e333a1ec679093a627880b574545",
         arm64_linux:  "4461b1eac8e16c8c312d49b909994130d90448726253a9461c15e996dee579fd",
         x86_64_linux: "f0b5551daafd44591095dc519bb7507306eea105f42e395a54dfd1b27ba8e904"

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
