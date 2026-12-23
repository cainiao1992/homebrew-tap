cask "qoderclicn" do
  arch arm: "arm64", intel: "x64"

  version "1.2.3"
  # All builds share the same release prefix and differ only in OS/arch.
  base_url = "https://static.qoder.com.cn/qoder-cli-cn/releases/#{version}/qoderclicn"

  sha256 arm:          "54013bc9afa774bdca6db56646a543a09edd0aa5047221f9e90baf8ddc872faa",
         x86_64:       "3972e7807cdb02fa27eeef4c40e7d02ce1a505b07e85c6255dce30bd7c4089f8",
         arm64_linux:  "9b1a7950dd5099b8024a8f21c5e0de0bcb695cf43c4948fc2cec5373fa7dcaee",
         x86_64_linux: "880fddd0a843cf8a6386cfac374dce4035198a2f2ea646b2dffef19eba7a68c6"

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
