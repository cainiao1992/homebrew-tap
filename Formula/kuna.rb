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
      url "https://github.com/Noelo-Lab/kuna/releases/download/v1.1011/kuna-v1.1011-macos-arm64.tar.gz"
      sha256 "d507f28bcef7f409c5c55b9216635ca8a0256b6fb01eb28eccc1e79843740229"
    else
      url "https://github.com/Noelo-Lab/kuna/releases/download/v1.1011/kuna-v1.1011-macos-x86_64.tar.gz"
      sha256 "1bc4d7c8d806f2870d6a85cf2cfff9e8f5469adc5b89c5fe39882a878f914f44"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Noelo-Lab/kuna/releases/download/v1.1011/kuna-v1.1011-linux-arm64.tar.gz"
      sha256 "fe257fbf65a55e60c326a4f0a8eacddb4f73a170103a682fd8cc899049472ec2"
    else
      url "https://github.com/Noelo-Lab/kuna/releases/download/v1.1011/kuna-v1.1011-linux-x86_64-musl.tar.gz"
      sha256 "5540bbee53a3884c92fd996a4b0c6b5abc54adb286974f8d8af90fd3b2953b34"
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
