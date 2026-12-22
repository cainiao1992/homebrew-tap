cask "shuffle" do
  version "0.5.10"
  sha256 "4816ddd00a587d22dfe7bbe54c7783f0bdcea10afb17065cf3b72682ee633fc1"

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
