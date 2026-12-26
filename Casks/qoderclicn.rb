cask "qoderclicn" do
  arch arm: "arm64", intel: "x64"

  version "1.2.6"
  # All builds share the same release prefix and differ only in OS/arch.
  base_url = "https://static.qoder.com.cn/qoder-cli-cn/releases/#{version}/qoderclicn"

  sha256 arm:          "2c9c39a7f3f3a61d57c9de83e15899a55a275dd2922fbe9ec692f77a2fda23a4",
         x86_64:       "ca0856ebb3ce7685795a44310a2351d49c67d31ae5a01f533b4f06033c15cbc7",
         arm64_linux:  "5011c8b813ba7fc28cf9eda321df9d8c71c6cee1a3f6dced486648aa3d7039ce",
         x86_64_linux: "25638ac73809e5a48d93adee11e894325cab918879215018c5ebee3d374efbf8"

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
