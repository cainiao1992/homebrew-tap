cask "codebuddy-code" do
  version "2.193.0"

  # Every build shares the same release prefix and differs only in OS, CPU
  # architecture and libc suffix.
  base_url = "https://acc-1258344699.cos.ap-guangzhou.myqcloud.com/@tencent-ai/codebuddy-code/releases/download/#{version}/codebuddy-code"

  on_macos do
    on_arm do
      sha256 "07aa804f14622f50503d06744af605a5686f265b41fb52b9dc527b31907e87a3"
      url "#{base_url}_Darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "6b732beea4dbd1af56c7141de52ca866fd4096b9e0392efdabf6ecc705d8843a"
      url "#{base_url}_Darwin_x86_64.tar.gz"
    end
    depends_on macos: :ventura
  end
  on_linux do
    on_arm do
      if File.exist?("/lib/libc.musl-aarch64.so.1") || `ldd /bin/ls 2>&1`.include?("musl")
        sha256 "3e5d428c54e4020b7c7c2b774ac4d6545fdaa1ef8f409e1cd73c29094b0263aa"
        url "#{base_url}_Linux_arm64_musl.tar.gz"
      else
        sha256 "53be842b9b779a524d566debc566608f9b3ab81f0b73c15e2c28c234a82d396b"
        url "#{base_url}_Linux_arm64.tar.gz"
      end
    end
    on_intel do
      if File.exist?("/lib/libc.musl-x86_64.so.1") || `ldd /bin/ls 2>&1`.include?("musl")
        sha256 "e44dc494dae19f81e0074e0832767f50d00d29528ed32fadd5ed9dd040b38a0b"
        url "#{base_url}_Linux_x86_64_musl.tar.gz"
      else
        sha256 "25e3f90db378f15e0303c01dbaa0d303b089fde3d05908cb8384144a679f50e6"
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
