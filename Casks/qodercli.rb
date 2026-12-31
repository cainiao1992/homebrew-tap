cask "qodercli" do
  arch arm: "arm64", intel: "x64"

  version "1.2.8"
  # All builds share the same release prefix and differ only in OS/arch.
  base_url = "https://qoder-ide.oss-accelerate.aliyuncs.com/qodercli/releases/#{version}/qodercli"

  sha256 arm:          "7fa5e70975ea6e1df1ae19268d9f0c4d27ead025a9d624215c4a0abc528e2b4a",
         x86_64:       "fdd24db6cfd5d457e29e26bf30b4372446038e64655247a36a9a0f539b3600ab",
         arm64_linux:  "68a3019aa5c236f868b776c6dd4c66c2df6b70ba8e175946c49f6b183cc16f0f",
         x86_64_linux: "0adc67e0f353ca91029c015ce9bd9bf861eda991a91867fadc98f0bca2c8a84d"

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
