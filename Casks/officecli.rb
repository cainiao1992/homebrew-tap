cask "officecli" do
  arch arm: "arm64", intel: "x64"
  os macos: "mac", linux: "linux"

  version "1.0.166"
  sha256 arm:          "d5ab604d33670a299af6e72e473eaae9c3509bdf81b71782b6f3ca22eae3417b",
         x86_64:       "aa7cb6605b69fc56b148ca9e9701cf297ec691c34720ff65fe5e2d41ba404f46",
         arm64_linux:  "32f97bb909cf591696789e718cb437373bb74b5095dae104ea9d858fcd284f9e",
         x86_64_linux: "bb1ca1f22ea3b10be89a305e285f00e2469d2fe83b7f41a3fcd6625e26b44712"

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
