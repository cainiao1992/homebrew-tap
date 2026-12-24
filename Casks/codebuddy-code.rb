cask "codebuddy-code" do
  version "2.191.6"

  # Every build shares the same release prefix and differs only in OS, CPU
  # architecture and libc suffix.
  base_url = "https://acc-1258344699.cos.ap-guangzhou.myqcloud.com/@tencent-ai/codebuddy-code/releases/download/#{version}/codebuddy-code"

  on_macos do
    on_arm do
      sha256 "c97e17c1504b74465dfbf825434896607ef57427fd5fc07dc817d97fc7285127"
      url "#{base_url}_Darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "00ba894c069c004a84ea084b7d5312a354a13f14756e57e835546c3b89980b75"
      url "#{base_url}_Darwin_x86_64.tar.gz"
    end
    depends_on macos: :ventura
  end
  on_linux do
    on_arm do
      if File.exist?("/lib/libc.musl-aarch64.so.1") || `ldd /bin/ls 2>&1`.include?("musl")
        sha256 "1f4fc3b26b7f16a01de1533b3e2c8849fe1af381c1057da27a6b4413e5318289"
        url "#{base_url}_Linux_arm64_musl.tar.gz"
      else
        sha256 "3ee85225349118cdb3b0201058faa9d356c298a71c365c0d7b15ae0e676f14f5"
        url "#{base_url}_Linux_arm64.tar.gz"
      end
    end
    on_intel do
      if File.exist?("/lib/libc.musl-x86_64.so.1") || `ldd /bin/ls 2>&1`.include?("musl")
        sha256 "1a08966cdc3da9a7d0a8e446f815b5aa21930746d50d96f848fc9d103c3068dc"
        url "#{base_url}_Linux_x86_64_musl.tar.gz"
      else
        sha256 "0898cc53a40da9973ece25051899d83e5e8bae3466c8f064c593ba49907fc752"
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
