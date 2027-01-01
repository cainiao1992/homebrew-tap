cask "qoderclicn" do
  arch arm: "arm64", intel: "x64"

  version "1.2.9"
  # All builds share the same release prefix and differ only in OS/arch.
  base_url = "https://static.qoder.com.cn/qoder-cli-cn/releases/#{version}/qoderclicn"

  sha256 arm:          "4663b24dc51962aa17522800dd968cb89cfda8a79cb6aa85ce9dc6c3c5bbe0c9",
         x86_64:       "7d13db170468ed745b7dbdeed1c154bda31c2da9d76514cac14e45d01f2d96c2",
         arm64_linux:  "f270c2ff465e511056c90d683032c055ae9348b82ff4a5f47e2e62c7ad080102",
         x86_64_linux: "ae8dedb8e2ecfadfc0a84e5ab79b32973f150e3147b9e13c4a544998b6c02a6b"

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
