cask "codebuddy-code" do
  version "2.191.9"

  # Every build shares the same release prefix and differs only in OS, CPU
  # architecture and libc suffix.
  base_url = "https://acc-1258344699.cos.ap-guangzhou.myqcloud.com/@tencent-ai/codebuddy-code/releases/download/#{version}/codebuddy-code"

  on_macos do
    on_arm do
      sha256 "13069766124a156a732fa8ac6a7ff9512b0455225d856b636bac2643296c0fd5"
      url "#{base_url}_Darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "1860bb39f5fe99759fb891368638eae5a5724688f70ef6542476749bcd38b222"
      url "#{base_url}_Darwin_x86_64.tar.gz"
    end
    depends_on macos: :ventura
  end
  on_linux do
    on_arm do
      if File.exist?("/lib/libc.musl-aarch64.so.1") || `ldd /bin/ls 2>&1`.include?("musl")
        sha256 "0b22aae746e5714102f9fab37381d03757fcc09eddeaf2cda9a0c39a127db501"
        url "#{base_url}_Linux_arm64_musl.tar.gz"
      else
        sha256 "19b57508ae84f281767cd0b6e8c1d9d4dde1fcc125fd4f6b4ec53b5e3ad48e92"
        url "#{base_url}_Linux_arm64.tar.gz"
      end
    end
    on_intel do
      if File.exist?("/lib/libc.musl-x86_64.so.1") || `ldd /bin/ls 2>&1`.include?("musl")
        sha256 "67932c8b96aa8dd96b58535c75cc029ebe5af17585d843de6711e548667e4dab"
        url "#{base_url}_Linux_x86_64_musl.tar.gz"
      else
        sha256 "ce5f729064e5ae8910d49c922503de3ea7c8abfd62553b6243fdb636f4dda8d8"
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
