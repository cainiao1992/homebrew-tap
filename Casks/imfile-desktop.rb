cask "imfile-desktop" do
  version "2.3.4"
  # macOS ships "imFile-<version>-arm64-mac.zip" (Apple Silicon) and
  # "imFile-<version>-mac.zip" (Intel); Linux ships
  # "imFile-<version>-arm64.AppImage" (aarch64) and
  # "imFile-<version>.AppImage" (x86_64). Both OSes share one `sha256` stanza
  # so Homebrew picks the key matching the platform it is installing on.
  sha256 arm:          "b588c862488ae2d7c3772456305d91f757de90305749a368caad3305f21c41d6",
         intel:        "8a3fd4be1a16f7d39fd79f63b14e375d4ecb7cf07d835e26fc109360d0a006e1",
         arm64_linux:  "f24d1914cc317938bd3e0e26d3b26bbe20984bbfbcd2a023ca62274bf889f762",
         x86_64_linux: "d241e5bb0f3c5a58e15ecf8cc61c135c1ac07c2a69c8f7e4a6453b05bb074d19"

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
