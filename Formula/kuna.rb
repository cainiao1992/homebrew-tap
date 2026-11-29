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
      url "https://github.com/Noelo-Lab/kuna/releases/download/v1.1009/kuna-v1.1009-macos-arm64.tar.gz"
      sha256 "3f14bd680a76795a4ea56139e4e4adf573a76a728c4b4fba66bf6bb2a78461c3"
    else
      url "https://github.com/Noelo-Lab/kuna/releases/download/v1.1009/kuna-v1.1009-macos-x86_64.tar.gz"
      sha256 "f3d82667925861f8ca1c3980ee802a1d24856afb19359d771789f5f69db0959f"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Noelo-Lab/kuna/releases/download/v1.1009/kuna-v1.1009-linux-arm64.tar.gz"
      sha256 "a0da9dcc562eacfce1714f6047ef15b112d678e4dd5b419d24badab9c61173bb"
    else
      url "https://github.com/Noelo-Lab/kuna/releases/download/v1.1009/kuna-v1.1009-linux-x86_64-musl.tar.gz"
      sha256 "e1befbe0becb5d99700bc058ec31b7503b2ebcedb4b2d8cdfc1ea10068220889"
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
