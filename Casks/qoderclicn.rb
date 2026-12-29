cask "qoderclicn" do
  arch arm: "arm64", intel: "x64"

  version "1.2.7"
  # All builds share the same release prefix and differ only in OS/arch.
  base_url = "https://static.qoder.com.cn/qoder-cli-cn/releases/#{version}/qoderclicn"

  sha256 arm:          "3ca8f897d8ab7af691b8fa35ca68c79ce8f25ec3cec5e0bbe955632880d4732a",
         x86_64:       "97f0669d2e078bf6bcecc511f98ab2d95d26734c7c1d21b5782bbe0b87e92207",
         arm64_linux:  "3d8f9d3cbd7d8c336e50d7e9ecad913997ba12ea8a373f54764bb1339866e142",
         x86_64_linux: "f6616fcec55fda31d18a58cad45661fad13196d21f5571e2e438326cd7becf0a"

  on_macos do
    url "#{base_url}-darwin-#{arch}.tar.gz"

    depends_on macos: :ventura
  end
  on_linux do
    url "#{base_url}-linux-#{arch}.tar.gz"
  end

  name "Qoder CLI CN"
  desc "Agentic coding platform CLI (China edition)"
  homepage "https://qoder.cn/"

  livecheck do
    url "https://static.qoder.com.cn/qoder-cli-cn/channels/manifest.json"
    strategy :json do |json|
      json["latest"]
    end
  end

  binary "qoderclicn"

  zap trash: [
    "~/.qoder-cn",
    "~/.qodersec",
  ]
end
