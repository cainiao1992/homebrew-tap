cask "qoderclicn" do
  arch arm: "arm64", intel: "x64"

  version "1.1.109"
  # All builds share the same release prefix and differ only in OS/arch.
  base_url = "https://static.qoder.com.cn/qoder-cli-cn/releases/#{version}/qoderclicn"

  sha256 arm:          "fef9101cd4db9eb48ed6b42ecbf652197b78d06e025084973f9e9cb835b7cb77",
         x86_64:       "5b86d88c711348a9566903f8009a4471ff2ccf846c5ae70bfc75fe9b331149b9",
         arm64_linux:  "e0065f0454c4fe3745970b4389068413a1a0497b28da902b78a8f1624305a981",
         x86_64_linux: "95ccbc0268d54307cd4c1c5f2ab67da8f8819d61010a87814c814d69079e56cc"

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
