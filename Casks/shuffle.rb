cask "shuffle" do
  version "0.5.8"
  sha256 "6c5e4fd95f38efbfe204c00ef9a08c5336e93d3e7eb14bf9fe062d5c9c6496b1"

  url "https://github.com/WizenPainter/shuffle/releases/download/v#{version}/Shuffle-#{version}.dmg"
  name "Shuffle"
  desc "GPU-rendered file manager"
  homepage "https://shuffleapp.co/"

  livecheck do
    url "https://github.com/WizenPainter/shuffle"
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Shuffle.app"

  zap trash: [
    "~/Library/Application Support/Shuffle",
    "~/Library/Preferences/com.shuffle.app.plist",
  ]
end
