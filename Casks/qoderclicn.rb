cask "qoderclicn" do
  arch arm: "arm64", intel: "x64"

  version "1.1.114"
  # All builds share the same release prefix and differ only in OS/arch.
  base_url = "https://static.qoder.com.cn/qoder-cli-cn/releases/#{version}/qoderclicn"

  sha256 arm:          "40cc3408b2baf2733caff11abccffa594531bdcb44924f6226008a2d79e1b9eb",
         x86_64:       "358e08c2c15550da7e2c6ef075fdb6f5d38dac8049b7df2dacc8542d63ed52f4",
         arm64_linux:  "427b1ab58acb2869167ede321228e3c2fc5771f095ebea6b433a582c848ad558",
         x86_64_linux: "e076a085c2288b82a6f7909a59bf1de37c20563e0b7f7ddb33cc3cb154743010"

  on_macos do
    url "#{base_url}-darwin-#{arch}.tar.gz"

    depends_on macos: :ventura
  end
  on_linux do
    url "#{base_url}-linux-#{arch}.tar.gz"
  end

  name "Qoder CLI CN"
  desc "Agentic coding platform CLI (China edition)"
  homepage "https://qoder.cn/"

  livecheck do
    url "https://static.qoder.com.cn/qoder-cli-cn/channels/manifest.json"
    strategy :json do |json|
      json["latest"]
    end
  end

  binary "qoderclicn"

  zap trash: [
    "~/.qoder-cn",
    "~/.qodersec",
  ]
end
