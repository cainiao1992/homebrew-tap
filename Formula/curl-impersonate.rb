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
      url "https://github.com/lexiforest/curl-impersonate/releases/download/v2.4.2/curl-impersonate-v2.4.2.arm64-macos.tar.gz"
      sha256 "9ee558d645486781105c97195bb261540339f40b2275fdb416b29718f537f6ee"
    else
      url "https://github.com/lexiforest/curl-impersonate/releases/download/v2.4.2/curl-impersonate-v2.4.2.x86_64-macos.tar.gz"
      sha256 "02d96d9a5ffd6f0a62431a9a69add5183a640eb90405064f8eb85f9f534cb5c0"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/lexiforest/curl-impersonate/releases/download/v2.4.2/curl-impersonate-v2.4.2.aarch64-linux-gnu.tar.gz"
      sha256 "edcb1cb8d218a7ed64bd23d6b769e6a1102d4bc8c15d6afac5b946261e0a339c"
    else
      url "https://github.com/lexiforest/curl-impersonate/releases/download/v2.4.2/curl-impersonate-v2.4.2.x86_64-linux-gnu.tar.gz"
      sha256 "e188d0f777afe0f084371d51363fc5afa75d4131855b4cd465ff2ac5712829c3"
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
