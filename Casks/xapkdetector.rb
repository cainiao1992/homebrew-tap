cask "xapkdetector" do
  version "0.03"
  sha256 arm:          "11a231ec845eab502020643fedfeef8582ccd175bcd20256a1bf02c4100d4bae",
         intel:        "11a231ec845eab502020643fedfeef8582ccd175bcd20256a1bf02c4100d4bae",
         x86_64_linux: "f32097684929836b53348a50cf99760b7f8a1a06db08724b08f5dea3f14d2db8"

  on_macos do
    url "https://github.com/horsicq/XAPKDetector/releases/download/#{version}/xapkdetector_mac_portable_#{version}.zip"

    app "XAPKD.app"
  end
  on_linux do
    url "https://github.com/horsicq/XAPKDetector/releases/download/#{version}/XAPKDetector-#{version}-x86_64.AppImage"

    depends_on arch: :x86_64

    binary "XAPKDetector-#{version}-x86_64.AppImage", target: "xapkdetector"
  end

  name "XAPKDetector"
  desc "APK/DEX file detector"
  homepage "https://github.com/horsicq/XAPKDetector"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  caveats do
    requires_rosetta
  end
end
