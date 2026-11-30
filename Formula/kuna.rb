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
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Noelo-Lab/kuna/releases/download/v1.1010/kuna-v1.1010-macos-arm64.tar.gz"
      sha256 "f7cc3b18640cf4bdfec3c3aaaa555c39099da1876c6ff160a78b7f3397ac137f"
    else
      url "https://github.com/Noelo-Lab/kuna/releases/download/v1.1010/kuna-v1.1010-macos-x86_64.tar.gz"
      sha256 "dd7cca549fc928cc7a99515cf3d4a620aca75b19863ad2d07e49edc2bc7bf9ce"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Noelo-Lab/kuna/releases/download/v1.1010/kuna-v1.1010-linux-arm64.tar.gz"
      sha256 "6f0df021d65a5598280669f42389ccd2749e154618c18c8458c307cc336d7b3e"
    else
      url "https://github.com/Noelo-Lab/kuna/releases/download/v1.1010/kuna-v1.1010-linux-x86_64-musl.tar.gz"
      sha256 "0a13c55bf3f509a22dab1a3d72881c410150f681ce58d4c53bf9d82511473b03"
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
