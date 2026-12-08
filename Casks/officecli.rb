cask "officecli" do
  arch arm: "arm64", intel: "x64"
  os macos: "mac", linux: "linux"

  version "1.0.164"
  sha256 arm:          "b4d2c7d9c331d898a9bc49e25e74d793862f24a8f863f9c5f4675e4c7592fce5",
         x86_64:       "1a48d9e3cc666a0650bb321acb158187054dc38377e2cb7262ae87656b85cf77",
         arm64_linux:  "842e35581e9e5936e23e4f0bb5f458c4a92afe84d2a37462d536d5f75ea06c2a",
         x86_64_linux: "5454cafbe0b923c20f2869e72ec8a01783f523e697e73726bf9f61b1a039fdcd"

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
