cask "qoderclicn" do
  arch arm: "arm64", intel: "x64"

  version "1.2.4"
  # All builds share the same release prefix and differ only in OS/arch.
  base_url = "https://static.qoder.com.cn/qoder-cli-cn/releases/#{version}/qoderclicn"

  sha256 arm:          "437027fea9684f7e04c047824ec6898767c98866a238632290afce0ed64cf7d1",
         x86_64:       "3b65dd6500c15816ea24002b2998ac6186420e86b75c6b08ad05c495e70fca69",
         arm64_linux:  "83c3ea7b2366c741487d17357f84c18ac91bae1c1862d0d38208d87fa44761cb",
         x86_64_linux: "c5770d1d522213b2995ac7c04772bc92873863aa8383fa018bd8c588807119fa"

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
