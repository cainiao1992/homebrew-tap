cask "rayburst" do
  version "4.1.4"
  sha256 arm:          "0044cc1622040924a94d9ea408d600b303a057bbac7a4a9804e5c37e006d2023",
         intel:        "45d40ec6cc244b51d61487da0023f281a025702b826301a9d9d1817980352d26",
         arm64_linux:  "e19fa4e3888d7e1591d1069e11530ff7e415114280319c0d1a346a9ae8f41b5b",
         x86_64_linux: "6b3ab2dd4a01a4e78aea7ab313890efc9f3d905a91db8e09abd5c88f7538ae7d"

  on_macos do
    # Upstream ships separate per-architecture DMGs rather than a universal one.
    arch arm: "aarch64", intel: "x64"

    url "https://github.com/AnInsomniacy/rayburst/releases/download/v#{version}/Rayburst_#{version}_#{arch}.dmg"

    app "Rayburst.app"

    # The upstream bundle is ad-hoc signed and not notarized; without removing
    # the Homebrew quarantine attribute macOS reports the app as "damaged".
    postflight_steps do
      run "xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Rayburst.app"]
    end

    # Browser integration registers a native messaging host in each supported
    # browser; these are the app's own manifest files, not the profile itself.
    zap trash: [
      "~/Library/Application Support/dev.aninsomniacy.rayburst",
      "~/Library/Application Support/Google/Chrome/NativeMessagingHosts/dev.aninsomniacy.rayburst.browser.json",
      "~/Library/Application Support/Mozilla/NativeMessagingHosts/dev.aninsomniacy.rayburst.browser.json",
      "~/Library/Caches/dev.aninsomniacy.rayburst",
      "~/Library/Logs/dev.aninsomniacy.rayburst",
      "~/Library/WebKit/dev.aninsomniacy.rayburst",
    ]
  end
  on_linux do
    # Linux AppImages use the "amd64" suffix where macOS uses "x64".
    arch arm: "aarch64", intel: "amd64"

    url "https://github.com/AnInsomniacy/rayburst/releases/download/v#{version}/Rayburst_#{version}_#{arch}.AppImage"

    # The target stays version-less: the bundled Tauri updater overwrites the
    # installed AppImage in place, so a versioned name would dangle.
    app_image "Rayburst_#{version}_#{arch}.AppImage", target: "Rayburst.AppImage"
  end

  name "Rayburst"
  desc "Download manager with BitTorrent, media, and browser integration"
  homepage "https://github.com/AnInsomniacy/rayburst"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  # The app bundles the Tauri updater (tauri-plugin-updater) pointed at its own
  # release channel, so it updates itself.
  auto_updates true
end
