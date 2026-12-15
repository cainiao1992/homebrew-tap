cask "codebuddy-code" do
  version "2.191.3"

  # Every build shares the same release prefix and differs only in OS, CPU
  # architecture and libc suffix.
  base_url = "https://acc-1258344699.cos.ap-guangzhou.myqcloud.com/@tencent-ai/codebuddy-code/releases/download/#{version}/codebuddy-code"

  on_macos do
    on_arm do
      sha256 "0e1167868c64173d06842ec3d689dae3b22d91fe77e12c7cdb773b75e9f55655"
      url "#{base_url}_Darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "b916603845c91c5f00b2901b54745244283ae5ea488eaa66f38057fc420d9cc1"
      url "#{base_url}_Darwin_x86_64.tar.gz"
    end
    depends_on macos: :ventura
  end
  on_linux do
    on_arm do
      if File.exist?("/lib/libc.musl-aarch64.so.1") || `ldd /bin/ls 2>&1`.include?("musl")
        sha256 "115037b12afadc5c598ba9cc4999d2a8e631c9870d31b1d16a5ff22a14a23671"
        url "#{base_url}_Linux_arm64_musl.tar.gz"
      else
        sha256 "c600d00084bce240a2b65f65a0e52c158d3b83b91b57aa17c5f26801d731cbb3"
        url "#{base_url}_Linux_arm64.tar.gz"
      end
    end
    on_intel do
      if File.exist?("/lib/libc.musl-x86_64.so.1") || `ldd /bin/ls 2>&1`.include?("musl")
        sha256 "a0b4a6eb8990e7d460e04727ebb30cf7b1010b1627ccac9343c8b90941011a84"
        url "#{base_url}_Linux_x86_64_musl.tar.gz"
      else
        sha256 "85ef6dfce633a1aae0f4caaaaaf8564d5d67d77c53763d0cebd92a498bbd54f4"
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
