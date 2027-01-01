cask "qodercli" do
  arch arm: "arm64", intel: "x64"

  version "1.2.9"
  # All builds share the same release prefix and differ only in OS/arch.
  base_url = "https://qoder-ide.oss-accelerate.aliyuncs.com/qodercli/releases/#{version}/qodercli"

  sha256 arm:          "346cd44b82d23e7a4ee5c0502799e06bed2b3bf23bcc0d1bb08d96df84085374",
         x86_64:       "6b1567ddd70ba70abed807c90db6674e10fbe91254d2a0e63ad9f94b677a7a8b",
         arm64_linux:  "e38f492e0727b70f0d524b34f0bea844463972498218e7ddd31c0e82018021c9",
         x86_64_linux: "5e2ac8a73134fbe013b7dfee6fe1f77206850e04eaac5c27bdffc3af403d056c"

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
