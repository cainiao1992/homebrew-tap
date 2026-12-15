cask "officecli" do
  arch arm: "arm64", intel: "x64"
  os macos: "mac", linux: "linux"

  version "1.0.165"
  sha256 arm:          "060994f5833462a78753145f2b882b30edb5a96c7536ef68a5a3b5deada7d393",
         x86_64:       "1cd125de6270b437439a96ecf1ebab9fa3717171ef46f5288c6080b98ec60de4",
         arm64_linux:  "c70f153ade9e0a141b5054f6aa9b98b26d2066de121c35da9541cf25f5d30c48",
         x86_64_linux: "cd86f8811322388cbc3790f720aa712271182b467b94b21cc4e32b7d124e9396"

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
