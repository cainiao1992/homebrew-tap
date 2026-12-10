cask "qoderclicn" do
  arch arm: "arm64", intel: "x64"

  version "1.1.110"
  # All builds share the same release prefix and differ only in OS/arch.
  base_url = "https://static.qoder.com.cn/qoder-cli-cn/releases/#{version}/qoderclicn"

  sha256 arm:          "5b6af880a60de39d61b20b0cd1dc76478478c2509f47a2c7fd0c93bbaaf623f4",
         x86_64:       "03132dfad20df73fcaccd9ff1edf6abfeedbbf64cacfe1a7d1f4fc35eb24b4f0",
         arm64_linux:  "90d4971f7a91fa7c50ad84842860b144c2b8f6625d3c13d88897e5664471fd9b",
         x86_64_linux: "a34365bf2dff675dcde4b99c1f37ffdbdb1a459d7aa7e00146a68861a9e90241"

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
