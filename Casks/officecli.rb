cask "officecli" do
  arch arm: "arm64", intel: "x64"
  os macos: "mac", linux: "linux"

  version "1.0.167"
  sha256 arm:          "1853bbdd313d5b01854ace3a92bccf460f6c9e22290567a8cc2b240242a3093e",
         x86_64:       "9dcb32827d80299c6f20b82bff6db13360c303fe2e1e050be8d1c013c625bf45",
         arm64_linux:  "c90042589a2c94a03797bbacbcec79141434fec8940fa970a153d95ce19f446e",
         x86_64_linux: "9ed340e1ca20cb4a99f6d970777d835d01b4f5860dbf48c03551b521912f2505"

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
