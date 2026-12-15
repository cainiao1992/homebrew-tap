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
  base_url = "https://github.com/Noelo-Lab/kuna/releases/download/v1.1021/kuna-v1.1021"

  if OS.mac?
    if Hardware::CPU.arm?
      url "#{base_url}-macos-arm64.tar.gz"
      sha256 "9b23d4a2f756eb84a89724bf69bfa100326fc9aa20aa87e626c14cf6b334de5e"
    else
      url "#{base_url}-macos-x86_64.tar.gz"
      sha256 "cbc03f9f94075ae2e63b9af7afdf0a2e931961a52583e0df0ca6f64e80f2e9fa"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "#{base_url}-linux-arm64.tar.gz"
      sha256 "ace297f59f24aa3b3a4f8e10cf1dad96769179968c74af75b5ed3bb5be8eb9b1"
    else
      url "#{base_url}-linux-x86_64-musl.tar.gz"
      sha256 "27455d2ac382c246c7949dfadd58d634588f28c6fded8b91b95a8db41214072a"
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
