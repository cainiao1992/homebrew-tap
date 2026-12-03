# Qvm: Qt Version Manager, a single-binary CLI for installing and managing Qt SDK versions.
class Qvm < Formula
  desc "Command-line tool for installing and managing Qt SDK versions"
  homepage "https://github.com/trollixx/qvm"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  # Upstream ships macOS binaries only; Linux is explicitly unsupported.
  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/trollixx/qvm/releases/download/v0.3.1/qvm-macos-arm64"
    sha256 "b0f3136221a02bcf650263229858d60bb8b1774e7a2ce7789928cf40d0309a41"
  else
    url "https://github.com/trollixx/qvm/releases/download/v0.3.1/qvm-macos-amd64"
    sha256 "e7674c19814ba4099958e3a4704224a472b221e6f76b304f68bebd1972cc661d"
  end

  def install
    binary = Hardware::CPU.arm? ? "qvm-macos-arm64" : "qvm-macos-amd64"
    # Bare release binaries download without the exec bit; restore it explicitly.
    bin.install binary => "qvm"
    chmod 0755, bin/"qvm"
    generate_completions_from_executable(bin/"qvm", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/qvm --version")
  end
end
