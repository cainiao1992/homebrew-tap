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
  base_url = "https://github.com/Noelo-Lab/kuna/releases/download/v1.1022/kuna-v1.1022"

  if OS.mac?
    if Hardware::CPU.arm?
      url "#{base_url}-macos-arm64.tar.gz"
      sha256 "600a464be7026bfa64afc5718f2518e947e89f5927459663410fa5df01814b43"
    else
      url "#{base_url}-macos-x86_64.tar.gz"
      sha256 "f7bee7023b7f7638cbc164154701f0746382e8bdbdefc8337b9993da74a2f27c"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "#{base_url}-linux-arm64.tar.gz"
      sha256 "5ca52d02a5bffcf7f0ab28092bb96cbe27653f27e949917324f5230b7b2d49c9"
    else
      url "#{base_url}-linux-x86_64-musl.tar.gz"
      sha256 "e0d93622a05daabf8c178ec7e2603d84134c934b718912cc1cf6c92cb3b78248"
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
