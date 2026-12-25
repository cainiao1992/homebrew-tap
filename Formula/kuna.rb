class Kuna < Formula
  desc "Binary decompiler built for agent-driven refinement"
  homepage "https://github.com/Noelo-Lab/kuna"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  # The Linux x86_64 build is the musl variant: upstream's glibc build asks for
  # GLIBC_2.39, which makes every run print "weak version `GLIBC_2.39' not
  # found" on older distributions (Debian 12, Ubuntu 22.04). The static musl
  # build has no runtime dependency at all. Only x86_64 ships a musl variant,
  # so arm64 Linux keeps the glibc build.
  # All four builds share one release prefix and differ only in OS/arch suffix.
  base_url = "https://github.com/Noelo-Lab/kuna/releases/download/v1.1024/kuna-v1.1024"

  if OS.mac?
    if Hardware::CPU.arm?
      url "#{base_url}-macos-arm64.tar.gz"
      sha256 "85a8b5ffbcf9f32d30c61abccdf2e7165f9216a767e60ba747a134ae682ea867"
    else
      url "#{base_url}-macos-x86_64.tar.gz"
      sha256 "3fb64e9d733201e02ce3be756aa54ed3016a2e6eebd9a5d273e369eabf169167"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "#{base_url}-linux-arm64.tar.gz"
      sha256 "8ea2e2cf07951ea8a4f62faad243caae5c17c2747b40cb16b67148a047fa58a7"
    else
      url "#{base_url}-linux-x86_64-musl.tar.gz"
      sha256 "f759a8240521d4f12e89c693a9e2b88249257f02111d376cd1796b141168e659"
    end
  end

  def install
    # Upstream tarballs wrap everything in kuna-<version>-<os>-<arch>/, and
    # Homebrew chdirs into a lone top-level directory while staging, so the
    # payload already sits directly in the working directory here.
    bin.install "kuna"
    doc.install "LICENSE", "NOTICE"
  end

  def caveats
    <<~EOS
      Kuna ships a skill that teaches coding agents how to drive its CLI.
      Install it once with:
        kuna install-skill
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kuna --version")
    # The SLEIGH specs are compiled into the binary; `docs` reads them back
    # without touching the network or any external data directory.
    assert_match "cli", shell_output("#{bin}/kuna docs")
  end
end
