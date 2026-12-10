cask "qodercli" do
  arch arm: "arm64", intel: "x64"

  version "1.1.110"
  # All builds share the same release prefix and differ only in OS/arch.
  base_url = "https://qoder-ide.oss-accelerate.aliyuncs.com/qodercli/releases/#{version}/qodercli"

  sha256 arm:          "0595cf66f9e68877f6260ce4563ec48ba277792931ea5ec06f640d14ceed7889",
         x86_64:       "5eecab37b7de9f140da7da73a615bc7ea63acd53364664b1663f9705d695f7ba",
         arm64_linux:  "46b7946e384fe5941c07c2a84cadb0a4941420cbb9e9b58ea934f28bdac5bd79",
         x86_64_linux: "54980b8f55c9acb7dae7d05731e95309d67aa6ab8e7287abad52e3ea54c258d6"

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
