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
      url "https://github.com/Noelo-Lab/kuna/releases/download/v1.1013/kuna-v1.1013-macos-arm64.tar.gz"
      sha256 "a9cdd2d7b09ff5f07f7ea940f7a45eba728ab6d3e0c63784c9c0466eff5d6cda"
    else
      url "https://github.com/Noelo-Lab/kuna/releases/download/v1.1013/kuna-v1.1013-macos-x86_64.tar.gz"
      sha256 "9618b1682ece69cdfa2ba47099d9c4c717b880711797968f4693530fac825b3e"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Noelo-Lab/kuna/releases/download/v1.1013/kuna-v1.1013-linux-arm64.tar.gz"
      sha256 "3503450c0a114b7b3a458397676013ccc80cf9b669de0171de1c7dc20a97e4c1"
    else
      url "https://github.com/Noelo-Lab/kuna/releases/download/v1.1013/kuna-v1.1013-linux-x86_64-musl.tar.gz"
      sha256 "4ba6c239fbec0a6a7ba43908be660335b099837b4073ccdb35166ae8dfec105d"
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
