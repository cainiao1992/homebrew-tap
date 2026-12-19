cask "qodercli" do
  arch arm: "arm64", intel: "x64"

  version "1.2.1"
  # All builds share the same release prefix and differ only in OS/arch.
  base_url = "https://qoder-ide.oss-accelerate.aliyuncs.com/qodercli/releases/#{version}/qodercli"

  sha256 arm:          "7e8dbbc195f564f6b67479801b3ea7368a3c942e2ede636eeeda859b2400e84c",
         x86_64:       "9a33e127551d38639ab69dd9dacfa1b060c4129aa8a0c9dd724f379fe5db1792",
         arm64_linux:  "29ce23135e0036a471f490eaac2e808356aadcb7594ad08467e76b63b29b503f",
         x86_64_linux: "0ca6773d8c2d05a019033d1ecd30a779689d1c36e04d121911b37a9f138b3f4b"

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
