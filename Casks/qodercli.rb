cask "qodercli" do
  arch arm: "arm64", intel: "x64"

  version "1.1.111"
  # All builds share the same release prefix and differ only in OS/arch.
  base_url = "https://qoder-ide.oss-accelerate.aliyuncs.com/qodercli/releases/#{version}/qodercli"

  sha256 arm:          "6c620c28d7ae8a96eb302def8a4573e8bd6a99d4295302537414c36361634fcc",
         x86_64:       "b14c4529c0f8a26fc4f6c0a75689d79c595132335195a17c3fa2534df6dccbc9",
         arm64_linux:  "7886ec6cf6c3e56cd01a54bc3be189084fbfe5a665372d35de4f92bc4310b905",
         x86_64_linux: "639dd8a726beef13d1373bc76728db7c94435522f82a651293f420653f0a3777"

  on_macos do
    url "#{base_url}-darwin-#{arch}.tar.gz"

    depends_on macos: :ventura
  end
  on_linux do
    url "#{base_url}-linux-#{arch}.tar.gz"
  end

  name "Qoder CLI"
  desc "Agentic coding platform CLI"
  homepage "https://qoder.com/"

  livecheck do
    url "https://qoder-ide.oss-accelerate.aliyuncs.com/qodercli/channels/manifest.json"
    strategy :json do |json|
      json["latest"]
    end
  end

  binary "qodercli"

  zap trash: [
    "~/.qoder",
    "~/.qoder-cli",
    "~/.qodersec",
  ]
end
