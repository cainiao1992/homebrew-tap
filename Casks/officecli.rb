cask "officecli" do
  arch arm: "arm64", intel: "x64"
  os macos: "mac", linux: "linux"

  version "1.0.168"
  sha256 arm:          "333fe8b946263a4e30d69a606c82f9d4dbcb9c01af6c16e70392b2b05cad4853",
         x86_64:       "5722c997ffa8cc6cf8b3351e5a406cd5d576c737b9a0514d8d251c8fcde25a45",
         arm64_linux:  "97a407137bb255cfd374fa4eebf6fa95d9e5903a11c8e7aaf3b80ddf9ef1dedb",
         x86_64_linux: "5b0a99e4dced4629da50bfd5e8d0cdb3c90b78bcb939636164753d094513747c"

  url "https://github.com/iOfficeAI/OfficeCLI/releases/download/v#{version}/officecli-#{os}-#{arch}"
  name "OfficeCLI"
  desc "AI-friendly CLI for Office documents (.docx, .xlsx, .pptx)"
  homepage "https://github.com/iOfficeAI/OfficeCLI"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  binary "officecli-#{os}-#{arch}", target: "officecli"
end
