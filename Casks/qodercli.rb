cask "qodercli" do
  arch arm: "arm64", intel: "x64"

  version "1.2.4"
  # All builds share the same release prefix and differ only in OS/arch.
  base_url = "https://qoder-ide.oss-accelerate.aliyuncs.com/qodercli/releases/#{version}/qodercli"

  sha256 arm:          "4543df50c6f99336c57682880dddae28f86f470b5dee02d77b031bb1719263bb",
         x86_64:       "c6641fa5967ea8c06a8f67ea56945e9977d3cfe935864216f83d196cf947f0a4",
         arm64_linux:  "7cdf277d4db91eacbe7c83f6d4f5f3d5a6dd63ddb114b561616df922cff80986",
         x86_64_linux: "f8cc297a1a1f3ff15e62342939933c76eccb8d62fd8346ce6c786b20519799ed"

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
