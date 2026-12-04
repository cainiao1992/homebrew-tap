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
      url "https://github.com/Noelo-Lab/kuna/releases/download/v1.1014/kuna-v1.1014-macos-arm64.tar.gz"
      sha256 "f1c7da24b31f4090c67a5628e6039701f2ad6d0e25bc57ab8b6fcc7bf1d60595"
    else
      url "https://github.com/Noelo-Lab/kuna/releases/download/v1.1014/kuna-v1.1014-macos-x86_64.tar.gz"
      sha256 "6a6bb79358df12297d6f62ada03cc123e2d7ad5eada0f7b35facbd3681f54a72"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Noelo-Lab/kuna/releases/download/v1.1014/kuna-v1.1014-linux-arm64.tar.gz"
      sha256 "c1a04da351e4659c408aa51857fbc3719e44bf5e66094d56c7ab9691c6cb0b2c"
    else
      url "https://github.com/Noelo-Lab/kuna/releases/download/v1.1014/kuna-v1.1014-linux-x86_64-musl.tar.gz"
      sha256 "94cbdbe7636f7e4c8f1c3f6d3bf157e7dc8e22863aa88cddbd020044ee783dd2"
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
