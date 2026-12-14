cask "qodercli" do
  arch arm: "arm64", intel: "x64"

  version "1.1.112"
  # All builds share the same release prefix and differ only in OS/arch.
  base_url = "https://qoder-ide.oss-accelerate.aliyuncs.com/qodercli/releases/#{version}/qodercli"

  sha256 arm:          "03c9abd4b5b9e09b4c3c2f9bf6276508efabc1184f55a96f792e9afaba2a523a",
         x86_64:       "918acf5b4634e2e0937e01a29199b89e4fedddb79e64755b4269a06779824567",
         arm64_linux:  "6a4da9f57bd502eec235deb5b467a9b8c8434e328a80faa51f0b5bf0a97c4cba",
         x86_64_linux: "4fa48ca8b40217e02a2f33848d0a4dd3977ad279169f80e06afa93d78da90ef2"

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
