cask "qodercli" do
  arch arm: "arm64", intel: "x64"

  version "1.2.0"
  # All builds share the same release prefix and differ only in OS/arch.
  base_url = "https://qoder-ide.oss-accelerate.aliyuncs.com/qodercli/releases/#{version}/qodercli"

  sha256 arm:          "6615dfc92bad3c4668161606afc8554a3e0c04a3e68b605df343f2c63e3ba26a",
         x86_64:       "6d564df32f1da5f3a39296c1a47d058f16f5fa91895bc418461055bd8eed5690",
         arm64_linux:  "e0442f5af7b74df7907a417fbf8eb4662825088d56c1a535bf67c22adaec0453",
         x86_64_linux: "865be7e1e31264b26d81b78535857007d7b35538670b366adceba7ea61ae7b0e"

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
