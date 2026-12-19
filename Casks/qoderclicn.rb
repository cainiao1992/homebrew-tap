cask "qoderclicn" do
  arch arm: "arm64", intel: "x64"

  version "1.2.1"
  # All builds share the same release prefix and differ only in OS/arch.
  base_url = "https://static.qoder.com.cn/qoder-cli-cn/releases/#{version}/qoderclicn"

  sha256 arm:          "bf5b330272becf63048d451036a774ce9fc4679ec264d3286332bc7b7a57597b",
         x86_64:       "7fedca3d72348bdf267f00a62b9c0906f7581bf084f7a320d1adaa37c6cde7ee",
         arm64_linux:  "7d2c5fb1f48e56f64207132f26af8a66d98c2240297eeb2e93cf2696508815db",
         x86_64_linux: "a59120c5f41ec79b9a515e00ceb91de98e74c40d6d07102160e0926f6cc770a4"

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
