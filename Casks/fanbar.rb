cask "fanbar" do
  version "0.11.2"
  sha256 "668ecbac4a623c0b9d9aef312e4a31a7416d7a7a697630461d84572bb8afb3d1"

  url "https://github.com/helson-lin/FanBar/releases/download/v#{version}/FanBar-#{version}.dmg"
  name "FanBar"
  desc "Menu bar fan control with temperature monitoring and fan curves"
  homepage "https://getfanbar.com/"

  livecheck do
    url "https://update.getfanbar.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on :macos

  app "FanBar.app"
  binary "#{appdir}/FanBar.app/Contents/Helpers/fanbar"

  # Paths created by a normal launch. The Group Containers, Application Scripts
  # and Containers entries are App Group artefacts for the menu bar widget and
  # are prefixed with the team ID.
  zap trash: [
    "~/Library/Application Scripts/64S5F787T9.local.fanbar.app",
    "~/Library/Application Scripts/local.fanbar.app.widget",
    "~/Library/Application Support/FanBar",
    "~/Library/Caches/local.fanbar.app",
    "~/Library/Containers/local.fanbar.app.widget",
    "~/Library/Group Containers/64S5F787T9.local.fanbar.app",
    "~/Library/HTTPStorages/local.fanbar.app",
    "~/Library/HTTPStorages/local.fanbar.app.binarycookies",
    "~/Library/Preferences/local.fanbar.app.plist",
    "~/Library/WebKit/local.fanbar.app",
  ]
end
