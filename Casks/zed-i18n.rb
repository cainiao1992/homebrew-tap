cask "zed-i18n" do
  arch arm: "aarch64", intel: "x86_64"

  version "1.32.0-i18n.2"
  # As of 1.15.0-i18n.2 upstream ships language-agnostic universal builds
  # ("Zed-i18n-macos-<arch>.dmg" / "zed-i18n-linux-<arch>.tar.gz") that bundle
  # all locales, so the previous per-language assets are gone.
  sha256 arm:          "8a6eb6fe80ef2e49a508a9420113d45c458269633bf1dc065f9e8975d5af94ae",
         intel:        "f7c0ad3d870bfeccba01fe4be1c1e9c09e3ad5524f8c1e66917ddc569f16a81c",
         arm64_linux:  "162ccc6bda79f3802fe5a48a3bd0aba55f22c74004d5d016c7c1a4cc1ec47b28",
         x86_64_linux: "437fbc31954efc3332e2fe277122b145e45330b5d6d1ada1e29252e0db57fbf3"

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
