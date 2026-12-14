cask "qoderclicn" do
  arch arm: "arm64", intel: "x64"

  version "1.1.112"
  # All builds share the same release prefix and differ only in OS/arch.
  base_url = "https://static.qoder.com.cn/qoder-cli-cn/releases/#{version}/qoderclicn"

  sha256 arm:          "f477884fc56d30811ac13e5e5283f188201913c9471f2c147d41cadc861a5ea8",
         x86_64:       "4b2fce32b53f5913c45c88d3649ebe338aa684ec988725fb70934807d6784838",
         arm64_linux:  "082dc8dcb11194496d980bfdec75c7e421cddaa2d723fdb3d920ccba8bff66eb",
         x86_64_linux: "461be61e1f52a30145d648233da13da86c8834c3299545a595f0c3ee5e83715d"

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
