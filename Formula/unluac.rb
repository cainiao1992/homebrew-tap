class Unluac < Formula
  # Use the actively maintained fork instead of the stale SourceForge release.
  desc "Decompiler for Lua bytecode versions 5.0 through 5.5"
  homepage "https://github.com/Jeong-Min-Cho/unluac"
  url "https://github.com/Jeong-Min-Cho/unluac/releases/download/v1.3.0/unluac-1.3.0.jar"
  sha256 "86995c422b9f03d181fac77e3ab23c72edc0a177fc723a4b585d59c183387a6e"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "openjdk"

  def install
    libexec.install "unluac-#{version}.jar" => "unluac.jar"
    bin.write_jar_script libexec/"unluac.jar", "unluac"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/unluac --version")
  end
end
