cask "qodercli" do
  arch arm: "arm64", intel: "x64"

  version "1.2.3"
  # All builds share the same release prefix and differ only in OS/arch.
  base_url = "https://qoder-ide.oss-accelerate.aliyuncs.com/qodercli/releases/#{version}/qodercli"

  sha256 arm:          "0d7f40673d45abbcbf4f1c09173795975a70108704ac515c2ae1bf4a724bf350",
         x86_64:       "440a7eadc64e8d6fe7632352164a8fb4ec5b3de469850fc23c8d33f48c67afff",
         arm64_linux:  "502f4c9e55a555a87bf335af4d714e3095921fa036556e9eb0fa36b3df51e114",
         x86_64_linux: "d155d16f124a86b72ca9460db43a990d5a69a5de7b22b79f573c50c798714ff0"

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
