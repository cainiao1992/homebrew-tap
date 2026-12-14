cask "codebuddy-code" do
  version "2.191.1"

  # Every build shares the same release prefix and differs only in OS, CPU
  # architecture and libc suffix.
  base_url = "https://acc-1258344699.cos.ap-guangzhou.myqcloud.com/@tencent-ai/codebuddy-code/releases/download/#{version}/codebuddy-code"

  on_macos do
    on_arm do
      sha256 "707d71f30f4817058e9f956bd913158106bed7cbb031b60a94e3f9d4bf6c795d"
      url "#{base_url}_Darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "ef35e0cce128194b6672545e29833050509edbcf45f259fd1d8fe0a65bafe286"
      url "#{base_url}_Darwin_x86_64.tar.gz"
    end
    depends_on macos: :ventura
  end
  on_linux do
    on_arm do
      if File.exist?("/lib/libc.musl-aarch64.so.1") || `ldd /bin/ls 2>&1`.include?("musl")
        sha256 "5d8ed63c6958ccc716875e1324e7270570e8634c596f3bf0cf7813b0fdb4db3d"
        url "#{base_url}_Linux_arm64_musl.tar.gz"
      else
        sha256 "6252944c6773c9a4b3b20403500fc5ccecb56e0b8871c09240c46b3885c24018"
        url "#{base_url}_Linux_arm64.tar.gz"
      end
    end
    on_intel do
      if File.exist?("/lib/libc.musl-x86_64.so.1") || `ldd /bin/ls 2>&1`.include?("musl")
        sha256 "38471a183fc4d4c4c35a453cda9c6e9676ab3cb2776458457eb61c4633a28799"
        url "#{base_url}_Linux_x86_64_musl.tar.gz"
      else
        sha256 "b52b5638ca3d69429c10c8dcdad3a55c023986a825f90302b49bb78c5d1c2613"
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
