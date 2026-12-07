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
      url "https://github.com/Noelo-Lab/kuna/releases/download/v1.1016/kuna-v1.1016-macos-arm64.tar.gz"
      sha256 "65079cb6c0e835b7c8da7c8070f9fcad5bccb5a3987354e0d92c1c3f02678118"
    else
      url "https://github.com/Noelo-Lab/kuna/releases/download/v1.1016/kuna-v1.1016-macos-x86_64.tar.gz"
      sha256 "020075a453635681e445b55f9da4b31a1fac33864001978978e95132915df975"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Noelo-Lab/kuna/releases/download/v1.1016/kuna-v1.1016-linux-arm64.tar.gz"
      sha256 "1ead869f0560d977b1a9d26870015b967cca25433617b166fc84a0e8dbab48e1"
    else
      url "https://github.com/Noelo-Lab/kuna/releases/download/v1.1016/kuna-v1.1016-linux-x86_64-musl.tar.gz"
      sha256 "d23e68601bef4bfd54bb0471baf694e841fda8c46a6b5e9f9248147309744383"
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
