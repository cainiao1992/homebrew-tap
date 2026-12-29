cask "qodercli" do
  arch arm: "arm64", intel: "x64"

  version "1.2.7"
  # All builds share the same release prefix and differ only in OS/arch.
  base_url = "https://qoder-ide.oss-accelerate.aliyuncs.com/qodercli/releases/#{version}/qodercli"

  sha256 arm:          "0ac4467c930b81650107aab6853e5d857427f5cf16c904e0686aab99e6d1809f",
         x86_64:       "fc421f4f92113433bc89c568fa52aef7d61c6bc96fa457db1cb7244debc0a070",
         arm64_linux:  "04549a0bafc44b6c2b6d492dfdb43207b2c03fd246a6cba62a9f5fcc1fc0110d",
         x86_64_linux: "7bee02c69f465bbc855106677b569c21b8108d80613459091cf0efafc24153e0"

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
