cask "codebuddy-code" do
  version "2.192.0"

  # Every build shares the same release prefix and differs only in OS, CPU
  # architecture and libc suffix.
  base_url = "https://acc-1258344699.cos.ap-guangzhou.myqcloud.com/@tencent-ai/codebuddy-code/releases/download/#{version}/codebuddy-code"

  on_macos do
    on_arm do
      sha256 "69a2f53f0a9ed05857d5effee4949a259ea25f57b06363b6c2c42bbc4291d828"
      url "#{base_url}_Darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "49c3208245baae1fa46a171d8e9f0d964b5b9399522c2a20099e814219241dce"
      url "#{base_url}_Darwin_x86_64.tar.gz"
    end
    depends_on macos: :ventura
  end
  on_linux do
    on_arm do
      if File.exist?("/lib/libc.musl-aarch64.so.1") || `ldd /bin/ls 2>&1`.include?("musl")
        sha256 "3462a8917fe7fbb7d8ec3015ba055bea597203cb2b22e7941221550516c8b963"
        url "#{base_url}_Linux_arm64_musl.tar.gz"
      else
        sha256 "a45dede94fc82bd92c7c07e729580e7eec3ad4d316c50dc8bd622450b7701126"
        url "#{base_url}_Linux_arm64.tar.gz"
      end
    end
    on_intel do
      if File.exist?("/lib/libc.musl-x86_64.so.1") || `ldd /bin/ls 2>&1`.include?("musl")
        sha256 "cb5452d9b7a5bcfa09af7bc08deec6a2b645fdbafcd0b1f3636fac2a8310352a"
        url "#{base_url}_Linux_x86_64_musl.tar.gz"
      else
        sha256 "d889343826439c4aec6538de50ae594b219d2ace03c36ae1fcc5700b4d3d8098"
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
