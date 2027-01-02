cask "imfile-desktop" do
  version "2.3.8"
  # macOS ships "imFile-<version>-arm64-mac.zip" (Apple Silicon) and
  # "imFile-<version>-mac.zip" (Intel); Linux ships
  # "imFile-<version>-arm64.AppImage" (aarch64) and
  # "imFile-<version>.AppImage" (x86_64). Both OSes share one `sha256` stanza
  # so Homebrew picks the key matching the platform it is installing on.
  sha256 arm:          "9ed831e6d2c8f6303dc9dd84cfdff7b4771c242cc459c07441a68bbc2c416f51",
         intel:        "d3ef1817f75e65b6c1bfd970a84dcbab11f2c476ab6ac789dd7417a82ec4c5fb",
         arm64_linux:  "e77fcc10f1acb485a57e3e8d9be9b92fede118cf1ef7cb6f24e609e2e2bacf03",
         x86_64_linux: "8520eed554c9f87d340529ec7dc0e78a0b616250e36afbb586790596ac7ed061"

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
