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
      url "https://github.com/lexiforest/curl-impersonate/releases/download/v2.3.3/curl-impersonate-v2.3.3.arm64-macos.tar.gz"
      sha256 "147eecbbb3d0973d6737a51e32dfd5ea82899607763204996b0b5442844b1df1"
    else
      url "https://github.com/lexiforest/curl-impersonate/releases/download/v2.3.3/curl-impersonate-v2.3.3.x86_64-macos.tar.gz"
      sha256 "2731db619cd38227a8f6535ca32c88b35080d3eb7c680a04c5b2ed884a0ff5f4"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/lexiforest/curl-impersonate/releases/download/v2.3.3/curl-impersonate-v2.3.3.aarch64-linux-gnu.tar.gz"
      sha256 "5b4ab3791832a567b4b81a8abaaf469e6fef4a7b39a43f2d9b12b7cd47c71dd7"
    else
      url "https://github.com/lexiforest/curl-impersonate/releases/download/v2.3.3/curl-impersonate-v2.3.3.x86_64-linux-gnu.tar.gz"
      sha256 "822cd5932e48dd7fb2dbd655d1aaa3de6334acd55b1fbe35566aa40765c43f55"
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
