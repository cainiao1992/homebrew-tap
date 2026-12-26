cask "shuffle" do
  version "0.6.0"
  sha256 "4afe2bfe8993b4f4fb4ab8e7c47ed37957bd3015a1eeb865239343abb30b7d08"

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
