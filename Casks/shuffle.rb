cask "shuffle" do
  version "0.5.7"
  sha256 "6d739beee76054e04f8e7e0f8f1571399485dee81051e0ef6a55cdc7f701075c"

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
