cask "qodercli" do
  arch arm: "arm64", intel: "x64"

  version "1.2.2"
  # All builds share the same release prefix and differ only in OS/arch.
  base_url = "https://qoder-ide.oss-accelerate.aliyuncs.com/qodercli/releases/#{version}/qodercli"

  sha256 arm:          "8e9f8098d63e34a3c52a8901c928b9e2d5e1abe8b6aa5a869bdaa2828cf9fa5b",
         x86_64:       "f5ae2435a4b5a26f0f8ca8c791325f51237f6e12b5f93a0787bf81948eded4a3",
         arm64_linux:  "42af2fe8c53743596cd506b4261f5f1a76ee2a8a0ae09f7194c9e84cc5c19f9a",
         x86_64_linux: "685ae2a3e46247f4072f81dd2f917820994b186fa759fecb978157624882400d"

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
