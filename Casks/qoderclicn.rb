cask "qoderclicn" do
  arch arm: "arm64", intel: "x64"

  version "1.2.5"
  # All builds share the same release prefix and differ only in OS/arch.
  base_url = "https://static.qoder.com.cn/qoder-cli-cn/releases/#{version}/qoderclicn"

  sha256 arm:          "87586059b294e594c52a22e599f321bf8224149675338ad7125b1019d0a250fe",
         x86_64:       "71ba00b934d0acbe94d823b4019bc34d0a713c0c6666312e751bef47a9076cf0",
         arm64_linux:  "2e372ad4a2acbed65f3c0ab508f671b450d133ad57170f3961229d8b907d3d66",
         x86_64_linux: "9f7b7cb34feec767a13ee16ba4a7c2c987bf9f3f34c6358f60c4795c96a814a4"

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
