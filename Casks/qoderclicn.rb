cask "qoderclicn" do
  arch arm: "arm64", intel: "x64"

  version "1.1.111"
  # All builds share the same release prefix and differ only in OS/arch.
  base_url = "https://static.qoder.com.cn/qoder-cli-cn/releases/#{version}/qoderclicn"

  sha256 arm:          "5177001805ab95057f2d3f2d4bed648144e660867d4b3b3bdce0aca5fdeb42c0",
         x86_64:       "3ec37939ca7a3f1d83fde57b01fe1bdd26aeff796b34a4648ee9bdf4b337c0c9",
         arm64_linux:  "329c9d1759986b73df38e961ae2ec8b6a4c7d866b8b7fd2483f832970678c79f",
         x86_64_linux: "d4bb921bac561558b03e7e7efa53f2e3b9279f8432df3d2861fa5d3bc30af126"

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
