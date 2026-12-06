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
      url "https://github.com/Noelo-Lab/kuna/releases/download/v1.1015/kuna-v1.1015-macos-arm64.tar.gz"
      sha256 "32759d29559fb80c2565134d904c91990a3538c238c399efe12a06e9ef0d8e16"
    else
      url "https://github.com/Noelo-Lab/kuna/releases/download/v1.1015/kuna-v1.1015-macos-x86_64.tar.gz"
      sha256 "a5a489012c81144c0a9051362ecec59fcc96f234f9c63d5a259c36febdcc5d8a"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Noelo-Lab/kuna/releases/download/v1.1015/kuna-v1.1015-linux-arm64.tar.gz"
      sha256 "6bc343b58b90f9c6cfd439fe4a4290a24f77096f2cf778acf287e518de49e522"
    else
      url "https://github.com/Noelo-Lab/kuna/releases/download/v1.1015/kuna-v1.1015-linux-x86_64-musl.tar.gz"
      sha256 "9719967325729c0c0e6002f0b13c0af90c31d2b27761c6d0eaaf9a411ff90461"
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
