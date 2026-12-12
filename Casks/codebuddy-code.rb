cask "codebuddy-code" do
  version "2.191.0"

  # Every build shares the same release prefix and differs only in OS, CPU
  # architecture and libc suffix.
  base_url = "https://acc-1258344699.cos.ap-guangzhou.myqcloud.com/@tencent-ai/codebuddy-code/releases/download/#{version}/codebuddy-code"

  on_macos do
    on_arm do
      sha256 "9e5402de43245a7004a6e0d611088e8a62e4af33e6d0e9185382e5f99b844051"
      url "#{base_url}_Darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "955e4c57217d8b1d35f4060a9d55636a34ef1f0adad009fa89fde7a63bda3674"
      url "#{base_url}_Darwin_x86_64.tar.gz"
    end
    depends_on macos: :ventura
  end
  on_linux do
    on_arm do
      if File.exist?("/lib/libc.musl-aarch64.so.1") || `ldd /bin/ls 2>&1`.include?("musl")
        sha256 "ed02ed92a8bd0d78d13f1c3bfd191aa66b27e291dbcfd9027ffb62bb088138a6"
        url "#{base_url}_Linux_arm64_musl.tar.gz"
      else
        sha256 "50bbe55d8aad7335dde371574bf9e8edcc9c58df0cc78f1929d6f177e34050c7"
        url "#{base_url}_Linux_arm64.tar.gz"
      end
    end
    on_intel do
      if File.exist?("/lib/libc.musl-x86_64.so.1") || `ldd /bin/ls 2>&1`.include?("musl")
        sha256 "2eaec56c0561e2b7150363dab2f7b0688d54fe16637fa83cae39b8705419b438"
        url "#{base_url}_Linux_x86_64_musl.tar.gz"
      else
        sha256 "8bdff5741a669762114ce9d2bab92b2bea3201781f78baa473b4dae14b18085f"
        url "#{base_url}_Linux_x86_64.tar.gz"
      end
    end
  end

  name "CodeBuddy Code"
  desc "AI-powered coding assistant for terminal, IDE, and GitHub"
  homepage "https://cnb.cool/codebuddy/codebuddy-code/"

  livecheck do
    url "https://acc-1258344699.cos.ap-guangzhou.myqcloud.com/@tencent-ai/codebuddy-code/releases/latest"
    strategy :page_match
    regex(/^(\d+(?:\.\d+)+)$/i)
  end

  binary "codebuddy"
  binary "codebuddy", target: "cbc"

  zap trash: [
    "~/.codebuddy",
    "~/.codebuddy.json",
  ]
end
