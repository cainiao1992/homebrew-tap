cask "qodercli" do
  arch arm: "arm64", intel: "x64"

  version "1.1.113"
  # All builds share the same release prefix and differ only in OS/arch.
  base_url = "https://qoder-ide.oss-accelerate.aliyuncs.com/qodercli/releases/#{version}/qodercli"

  sha256 arm:          "262d4585adf0ede2efd101e2b2f3f535a87bbb3eeda0d7dc5da9575ee97cec28",
         x86_64:       "6888b03d91966113ef6d349cb1688e6cf3e003ec8455a169d86e1c508fa28235",
         arm64_linux:  "362c8c0a77d26394d861c555819bedfe69ae8e4a580d9544abae5dd83f742450",
         x86_64_linux: "d9ad39eeec1536c61e3a1e85619e4a00def089fb9b8feb21208a075b2efeb317"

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
