cask "imfile-desktop" do
  version "2.3.5"
  # macOS ships "imFile-<version>-arm64-mac.zip" (Apple Silicon) and
  # "imFile-<version>-mac.zip" (Intel); Linux ships
  # "imFile-<version>-arm64.AppImage" (aarch64) and
  # "imFile-<version>.AppImage" (x86_64). Both OSes share one `sha256` stanza
  # so Homebrew picks the key matching the platform it is installing on.
  sha256 arm:          "a10fcd66e9ab458665742ea74cccfac6153dc4c6e453c67c0d9e6dc5d14a6575",
         intel:        "36ef2c4acb32909c2d7e2fc156256b686fd5ce031ce032f182d265027d80b67d",
         arm64_linux:  "44730627bc78531fe4fa54b81343948863901183cfbad58c043cdabe521f52e9",
         x86_64_linux: "0a3664f2d392c4ad5313e6c2ee1899e6e2602642e71bf64d572230b35055567b"

  on_macos do
    arch arm: "arm64-mac", intel: "mac"

    url "https://github.com/imfile-io/imfile-desktop/releases/download/v#{version}/imFile-#{version}-#{arch}.zip"

    # Kept inside the block: a top-level `depends_on macos:` marks the cask as
    # macOS-only, which would stop Homebrew from bumping the Linux checksums
    # and make Linux installs unsupported.
    depends_on macos: :monterey

    app "imFile.app"

    # The upstream release is ad-hoc signed; without removing the Homebrew
    # quarantine attribute macOS reports the bundle as "damaged".
    postflight_steps do
      run "xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/imFile.app"]
    end

    # macOS-only cleanup paths under ~/Library.
    zap trash: [
      "~/Library/Application Support/app.imfile.native",
      "~/Library/Caches/app.imfile.native",
      "~/Library/Logs/app.imfile.native",
      "~/Library/Preferences/app.imfile.native.plist",
      "~/Library/Saved Application State/app.imfile.native.savedState",
    ]
  end
  on_linux do
    arch arm: "-arm64"

    url "https://github.com/imfile-io/imfile-desktop/releases/download/v#{version}/imFile-#{version}#{arch}.AppImage"

    app_image "imFile-#{version}#{arch}.AppImage"
  end

  name "imFile"
  desc "Full-featured download manager"
  homepage "https://github.com/imfile-io/imfile-desktop"

  livecheck do
    url :homepage
    # Upstream sometimes publishes a release without uploading any assets
    # (v2.3.5 shipped a changelog and zero files). Such a version cannot be
    # installed, so don't offer it for bumping; the check resumes on its own
    # once a release carries assets again.
    strategy :github_latest do |json, regex|
      next if json["assets"].blank?

      json["tag_name"]&.[](regex, 1)
    end
  end
end
