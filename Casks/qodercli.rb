cask "qodercli" do
  arch arm: "arm64", intel: "x64"

  version "1.2.6"
  # All builds share the same release prefix and differ only in OS/arch.
  base_url = "https://qoder-ide.oss-accelerate.aliyuncs.com/qodercli/releases/#{version}/qodercli"

  sha256 arm:          "ae12f1548876aa02f7fa37efa446dd9302a3963ea073d4e9ecb865555c499581",
         x86_64:       "035d013ab1272dbab277205f268256e3253492d9719061616ae2e73e495f3e2f",
         arm64_linux:  "e9e359f04254e5fefd8a2bffd4913d3f2c0239332fb1aeb9b77d3ee1b146863a",
         x86_64_linux: "c567733e1f45b5d3da5b6428c384578d0161d6b68459c8d08889cbc9b13fb0ac"

  on_macos do
    url "#{base_url}-darwin-#{arch}.tar.gz"

    depends_on macos: :ventura
  end
  on_linux do
    url "#{base_url}-linux-#{arch}.tar.gz"
  end

  name "Qoder CLI"
  desc "Agentic coding platform CLI"
  homepage "https://qoder.com/"

  livecheck do
    url "https://qoder-ide.oss-accelerate.aliyuncs.com/qodercli/channels/manifest.json"
    strategy :json do |json|
      json["latest"]
    end
  end

  binary "qodercli"

  zap trash: [
    "~/.qoder",
    "~/.qoder-cli",
    "~/.qodersec",
  ]
end
