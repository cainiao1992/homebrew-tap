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
  base_url = "https://github.com/Noelo-Lab/kuna/releases/download/v1.1023/kuna-v1.1023"

  if OS.mac?
    if Hardware::CPU.arm?
      url "#{base_url}-macos-arm64.tar.gz"
      sha256 "90e28f31e281e7322a396e280ba745419739a5a19a33b64bcfa594d2f2958e14"
    else
      url "#{base_url}-macos-x86_64.tar.gz"
      sha256 "25abd93ec6dde1b95edc4373022c4651d26cfd5b0c329baaf4547e4c3971cd55"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "#{base_url}-linux-arm64.tar.gz"
      sha256 "8833a1409ca0f8f8f58a7285bb4778b4816b8d4052cd0831cd9b58dd4e731cd4"
    else
      url "#{base_url}-linux-x86_64-musl.tar.gz"
      sha256 "42b06f79f7cf5e16d2eda833d03a14be93d850dc18be92e95411c5b6e158771b"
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
