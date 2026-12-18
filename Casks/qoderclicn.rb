cask "qoderclicn" do
  arch arm: "arm64", intel: "x64"

  version "1.2.0"
  # All builds share the same release prefix and differ only in OS/arch.
  base_url = "https://static.qoder.com.cn/qoder-cli-cn/releases/#{version}/qoderclicn"

  sha256 arm:          "f49a88c335fe0997523cb056d78f2eba287b0cab1c970f8cddb0a3a3cf98a942",
         x86_64:       "5c27cf20435739a07dfd44a8739b8c1458ea4e82e52bd770575a5d31c3e18bbd",
         arm64_linux:  "44e597ea0f0a3123aa5c64f5b59de68fccaaa4eae4d3dcf0621e8fff653e4f77",
         x86_64_linux: "b7cdfba1d055bb2244593e1e4022e673a415a3f895a2220518cdcdb02be74a72"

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
