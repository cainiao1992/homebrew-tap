cask "qoderclicn" do
  arch arm: "arm64", intel: "x64"

  version "1.2.2"
  # All builds share the same release prefix and differ only in OS/arch.
  base_url = "https://static.qoder.com.cn/qoder-cli-cn/releases/#{version}/qoderclicn"

  sha256 arm:          "9e0203f61b12c3a552e5d07d5334874983d874b4683c768906fe0c1ae036c8b7",
         x86_64:       "13e1a5bab7b5cdcf6ed06a6a82e800de54ce76e7893cfbd6ade53fe7f847046b",
         arm64_linux:  "30b858b7b0378d0a74ee2bcfc6a8110aa26a89a2ca38b45d8654d35f5bb4a4ab",
         x86_64_linux: "4104d3e21f5c21bfd58ef4f25a57bdb017e443f55e915b2c8549cd9853123fa2"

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
