cask "qoderclicn" do
  arch arm: "arm64", intel: "x64"

  version "1.2.8"
  # All builds share the same release prefix and differ only in OS/arch.
  base_url = "https://static.qoder.com.cn/qoder-cli-cn/releases/#{version}/qoderclicn"

  sha256 arm:          "263e8f948e75f826ec13db43ff946df6a2a9b562fbf1cff065ea9bc57e5a2d5b",
         x86_64:       "a7e68f65178327399b5ca025fc2b33d44ab66b678450cbb610a190f1e644bddb",
         arm64_linux:  "1c4c711041ea2d48e3467afcf129a7934ca1623e5b1f70291a2d57c02443a752",
         x86_64_linux: "a9f30e55b0a80d724786ee4b0782290e7283b2971bf13098d0a6f4c99bcfb11b"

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
