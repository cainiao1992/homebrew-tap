cask "qodercli" do
  arch arm: "arm64", intel: "x64"

  version "1.2.5"
  # All builds share the same release prefix and differ only in OS/arch.
  base_url = "https://qoder-ide.oss-accelerate.aliyuncs.com/qodercli/releases/#{version}/qodercli"

  sha256 arm:          "764537eda9b0a2262a672a766d50055b863bd1361d7ad342ca1a3966435b1e0d",
         x86_64:       "5d54673f64fa5e343e7006e4355c2c0c09b194b3c0c72bb13ba55ed8b2c80354",
         arm64_linux:  "b82439142ec015016d3b255e36037ca2414268329e37ed377ae19b745837bebd",
         x86_64_linux: "9bad09992359d2f7503aec7119e6a0149f5c67ea8db08af09dee2fff7fece30e"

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
