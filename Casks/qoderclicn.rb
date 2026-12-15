cask "qoderclicn" do
  arch arm: "arm64", intel: "x64"

  version "1.1.113"
  # All builds share the same release prefix and differ only in OS/arch.
  base_url = "https://static.qoder.com.cn/qoder-cli-cn/releases/#{version}/qoderclicn"

  sha256 arm:          "787a2547d68e4b63ba1faaf4661528ca6e7836d52338f248d1e0a117a2e4c75a",
         x86_64:       "12865a8dcd13786a5cba69b9dc0718fd8a2759da05fba06bc90277b210adc6c3",
         arm64_linux:  "122f402a89ad12778f935d2e27c88c21dccb42099ff67933419a80f904d557b5",
         x86_64_linux: "1b9ad8198c4ee67c451cee24d10baadcb7090035aacc8e91e5eadccc184ba37b"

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
