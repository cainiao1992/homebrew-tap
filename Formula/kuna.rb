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
  base_url = "https://github.com/Noelo-Lab/kuna/releases/download/v1.1019/kuna-v1.1019"

  if OS.mac?
    if Hardware::CPU.arm?
      url "#{base_url}-macos-arm64.tar.gz"
      sha256 "6aaf525973971a3bc3e6d5c21fd72304a2ae8cc93512c7cf7c289b03346e8fd0"
    else
      url "#{base_url}-macos-x86_64.tar.gz"
      sha256 "ce3ef81d2a86a1a4f98139e257a15a05a8aabe22653c2272e2d9757ffe226980"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "#{base_url}-linux-arm64.tar.gz"
      sha256 "2a903594f720629ec0725a5ba8115a9084f2e7f5e6eb8cb9b88a37dd9f2e411a"
    else
      url "#{base_url}-linux-x86_64-musl.tar.gz"
      sha256 "df9e0f58a1d9b8a1ad526794a8266c3ca5602dcdeaf62dac377dd2c66122db6a"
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
