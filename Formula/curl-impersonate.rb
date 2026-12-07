class CurlImpersonate < Formula
  desc "Curl build that impersonates browser TLS and HTTP/2 fingerprints"
  homepage "https://github.com/lexiforest/curl-impersonate"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  # Upstream publishes one tarball per OS/architecture pair. The Linux builds
  # link only against glibc (zlib, brotli, zstd, nghttp2, BoringSSL and c-ares
  # are compiled in statically) and need GLIBC_2.17 or newer.
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/lexiforest/curl-impersonate/releases/download/v2.4.1/curl-impersonate-v2.4.1.arm64-macos.tar.gz"
      sha256 "e80bb11c6ae2de8be87870051c1ecd80cba79ac5b0757fc93fe99ebfaeab22ac"
    else
      url "https://github.com/lexiforest/curl-impersonate/releases/download/v2.4.1/curl-impersonate-v2.4.1.x86_64-macos.tar.gz"
      sha256 "691fbd66d65ff5a1b2f3f6f604541a7348fbd059da32bb88934f21c021ba102e"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/lexiforest/curl-impersonate/releases/download/v2.4.1/curl-impersonate-v2.4.1.aarch64-linux-gnu.tar.gz"
      sha256 "2cac36874c8451d38411cf61ff86c5b66c76828380d949c2f2a35c92a0b6e2c5"
    else
      url "https://github.com/lexiforest/curl-impersonate/releases/download/v2.4.1/curl-impersonate-v2.4.1.x86_64-linux-gnu.tar.gz"
      sha256 "cf56b16060d2a1055567e26fe84f566f8239c7a6f82d62e23044a624de98c599"
    end
  end

  def install
    bin.install "curl-impersonate"
    # One wrapper per impersonation target; each execs the binary beside it.
    bin.install Dir["curl_*"]
    doc.install Dir["LICENSE*"]
  end

  test do
    version_output = shell_output("#{bin}/curl-impersonate --version")
    assert_match "IMPERSONATE", version_output
    assert_match "ECH", version_output
    assert_match "--impersonate", shell_output("#{bin}/curl-impersonate --help all")
    # Upstream stamps the release tag into the macOS build only; the Linux
    # build reports "curl-impersonate/local".
    assert_match version.to_s, version_output if OS.mac?
    # The wrapper must resolve the binary installed next to it.
    assert_match "IMPERSONATE", shell_output("#{bin}/curl_chrome152 --version")
  end
end
