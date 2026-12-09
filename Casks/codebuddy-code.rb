cask "codebuddy-code" do
  version "2.190.0"

  # Every build shares the same release prefix and differs only in OS, CPU
  # architecture and libc suffix.
  base_url = "https://acc-1258344699.cos.ap-guangzhou.myqcloud.com/@tencent-ai/codebuddy-code/releases/download/#{version}/codebuddy-code"

  on_macos do
    on_arm do
      sha256 "723659bfd3d3b9c2f2c56c50c0bbabb9165f4351ca70c754a64e28dcc0e36ff7"
      url "#{base_url}_Darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "4ad5711d3c2598d9c9ea6fa9e780e39bfa865e4611bffa346050f6da791130e5"
      url "#{base_url}_Darwin_x86_64.tar.gz"
    end
    depends_on macos: :ventura
  end
  on_linux do
    on_arm do
      musl = File.exist?("/lib/libc.musl-aarch64.so.1") || `ldd /bin/ls 2>&1`.include?("musl")
      libc = musl ? "_musl" : ""
      digest = if musl
        "7a3913836fdb6d5a5ed6d425c27949205f60e02bc26d57b2c1e56801178425a7"
      else
        "6d2a43b16ab38c8f778f79e65df7ba970297841b84c5367c0b8e29b5300837ca"
      end

      sha256 digest
      url "#{base_url}_Linux_arm64#{libc}.tar.gz"
    end
    on_intel do
      musl = File.exist?("/lib/libc.musl-x86_64.so.1") || `ldd /bin/ls 2>&1`.include?("musl")
      libc = musl ? "_musl" : ""
      digest = if musl
        "b04607ecbbbd38099bd7b697550e49e9c155d1d4357cfa00512a6fbf0ebf20d1"
      else
        "c5b8535e05759648803d86edc9f61664dbf97b04e67f470502a377ab765c3a45"
      end

      sha256 digest
      url "#{base_url}_Linux_x86_64#{libc}.tar.gz"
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
