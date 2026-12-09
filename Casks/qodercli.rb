cask "qodercli" do
  arch arm: "arm64", intel: "x64"

  version "1.1.109"
  # All builds share the same release prefix and differ only in OS/arch.
  base_url = "https://qoder-ide.oss-accelerate.aliyuncs.com/qodercli/releases/#{version}/qodercli"

  sha256 arm:          "7d9a483ace19e221519b8926052bfd64d62d6bf98577c0678d7221392e53e793",
         x86_64:       "79413acb008858a506fd24d2930365f97783948b093a3df519b2ba1ba4b4a7dd",
         arm64_linux:  "cb95cd0ba1c450a39ec9111b1c251781669673d4349aa216f92e99019019c70e",
         x86_64_linux: "4d49483e0d87bfc391bc5491eb672dbc47ba0280fdc41403fa032aa32066c41d"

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
