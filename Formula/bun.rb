class Bun < Formula
  desc "Incredibly fast JavaScript runtime, bundler, transpiler and package manager"
  homepage "https://bun.sh/"
  version "1.4.5"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
    regex(/bun-v?(\d+(?:\.\d+)+)/i)
  end

  # All platform variants share one download prefix and differ only in
  # "darwin/linux" plus the CPU variant suffix.
  base_url = "https://github.com/oven-sh/bun/releases/download/bun-v#{version}/bun"

  if OS.mac?
    if Hardware::CPU.arm? || Hardware::CPU.in_rosetta2?
      url "#{base_url}-darwin-aarch64.zip"
      sha256 "b5d6bc2e13caf14e57c89661e89efd073ff16165b41bfe43882616410609cd10" # bun-darwin-aarch64.zip
    elsif Hardware::CPU.avx2?
      url "#{base_url}-darwin-x64.zip"
      sha256 "a4972e778cce4b6a194d7d289f326aa61576d71d80b7a53e9da2f3739566e5fd" # bun-darwin-x64.zip
    else
      url "#{base_url}-darwin-x64-baseline.zip"
      sha256 "fb0121739a7e80e7511b6bfe4d2116422b48ba18a013acadef0c425348e95891" # bun-darwin-x64-baseline.zip
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "#{base_url}-linux-aarch64.zip"
      sha256 "18656a3bf0ea5641f5796ae4213b75255579a70a0fded2f337933785568cdf84" # bun-linux-aarch64.zip
    elsif Hardware::CPU.avx2?
      url "#{base_url}-linux-x64.zip"
      sha256 "94559b3b528995a49452f9f2404cec74f2efd7d06e0a000a8cd214b02c3666eb" # bun-linux-x64.zip
    else
      url "#{base_url}-linux-x64-baseline.zip"
      sha256 "dcb23a18a1c2fff12d57bcef696dbbb42eb67fde29f43816ecb595459a24c463" # bun-linux-x64-baseline.zip
    end
  else
    odie "Unsupported platform. Please submit a bug report here: https://bun.sh/issues\n#{OS.report}"
  end

  # TODO: to become an official formula we need to build from source
  def install
    bin.install "bun"
    ENV["BUN_INSTALL"] = bin.to_s
    generate_completions_from_executable(bin/"bun", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bun -v")
  end
end
