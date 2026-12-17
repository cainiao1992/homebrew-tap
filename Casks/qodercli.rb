cask "qodercli" do
  arch arm: "arm64", intel: "x64"

  version "1.1.114"
  # All builds share the same release prefix and differ only in OS/arch.
  base_url = "https://qoder-ide.oss-accelerate.aliyuncs.com/qodercli/releases/#{version}/qodercli"

  sha256 arm:          "e08590d265003cf1c6ee1f5a41f9c76974eb2478d336cd7add850b30b9cb82ba",
         x86_64:       "2613bc5bbb988c12ebe9f0106fa0d7a068c68e5a1eeb01af3cfa0fbb37eaadd4",
         arm64_linux:  "bee5ac07628b400c333dbfd24a88927361f027c8f3b821acd5ea6b0e8ad2fb6e",
         x86_64_linux: "a49152a9a95bc332bbd39db33ec2b9e5b8951f0ea9204d2258c753f851eeb381"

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
