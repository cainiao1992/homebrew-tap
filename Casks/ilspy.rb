cask "ilspy" do
  version "11.3.0,10298"
  release = version.csv.first
  build = version.csv.second

  sha256 "b5357e3f15f818f47547a15377a6f91912905abb86a9fddf5ca9a1e4fb17e2aa"

  url "https://github.com/icsharpcode/ILSpy/releases/download/v#{release.major_minor}/ILSpy_macos-arm64_#{release}.#{build}.zip"
  name "ILSpy"
  desc ".NET decompiler and assembly browser"
  homepage "https://github.com/icsharpcode/ILSpy/"

  livecheck do
    url :homepage
    strategy :github_latest do |json|
      mac_asset = json["assets"]&.find { |asset| asset["name"].start_with?("ILSpy_macos-arm64_") }
      next if mac_asset.blank?

      asset_version = mac_asset["name"][/ILSpy_macos-arm64_(\d+(?:\.\d+)+)\.zip/i, 1]
      asset_version&.sub(/\.(\d+)$/, ",\\1")
    end
  end

  depends_on arch: :arm64
  depends_on :macos

  app "ILSpy.app"

  postflight_steps do
    run "xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/ILSpy.app"]
  end

  zap trash: "~/Library/Application Support/ICSharpCode"
end
