cask "officecli" do
  arch arm: "arm64", intel: "x64"
  os macos: "mac", linux: "linux"

  version "1.0.169"
  sha256 arm:          "5fe01601bef2292b47aae2e0326c5426edc1353184c82dabf22560a010edaed6",
         x86_64:       "3a1220b79321cd9b77205ba81023982ec2f0b1a0ebffb9b97df959d27f8e24cc",
         arm64_linux:  "aa09a82969c5ca671cfeff59d524b60d15c5476b6cf701c44bc1d6d964cc60f3",
         x86_64_linux: "e3649bbb9123e59fe5cb570374a7a4c5b97b0f268ad61f78f2aa8fc9c13e7435"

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
