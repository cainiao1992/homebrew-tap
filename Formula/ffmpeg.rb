class Ffmpeg < Formula
  desc "Play, record, convert and stream audio and video (static build)"
  homepage "https://ffmpeg.martin-riedl.de/"
  # --enable-gpl --enable-version3, with x264, x265 and vvenc linked in.
  license "GPL-3.0-or-later"

  # Upstream's only stable alias is the mutable `redirect/latest/...` path, so
  # every URL pins a build-stamped directory (`<unix-ts>_<release>`) instead.
  # Each platform/arch pair carries its own stamp and they all move together on
  # a version bump, hashes included. The release tag doubles as the version, so
  # no `version` stanza is needed.
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://ffmpeg.martin-riedl.de/download/macos/arm64/1795207104_9.1/ffmpeg.zip"
      sha256 "1f66e9a690a7f1c9e60b012379f8869c11818d1797f45b21dbb2f2564ba61ae1"

      resource "ffprobe" do
        url "https://ffmpeg.martin-riedl.de/download/macos/arm64/1795207104_9.1/ffprobe.zip"
        sha256 "6ef2df5f575042923a28537ab37adf936f28bf3e7b85de23a1447ed447ec1dbd"
      end

      resource "ffplay" do
        url "https://ffmpeg.martin-riedl.de/download/macos/arm64/1795207104_9.1/ffplay.zip"
        sha256 "aca254ff38e39185f833127edd003e2c1e3c766c588cc3780186a8eda75ebdf6"
      end
    else
      url "https://ffmpeg.martin-riedl.de/download/macos/amd64/1795212433_9.1/ffmpeg.zip"
      sha256 "35b3d82cccc2c1d644d49d15f5e57eb913a08ef68f798042c90eecec62c51f1e"

      resource "ffprobe" do
        url "https://ffmpeg.martin-riedl.de/download/macos/amd64/1795212433_9.1/ffprobe.zip"
        sha256 "41ca7b7cba7992e33f1da3f1bf54db8ec103a4d387b1bfac3162062e8b1074ad"
      end

      resource "ffplay" do
        url "https://ffmpeg.martin-riedl.de/download/macos/amd64/1795212433_9.1/ffplay.zip"
        sha256 "e4ee17a88e82f6c684a0d2ba27aea8d56b1198d4cbc95dada5688c702b650a9e"
      end
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://ffmpeg.martin-riedl.de/download/linux/arm64/1795204341_9.1/ffmpeg.zip"
      sha256 "e42242dd20b01cf9fe6cff1902b6e5e72be07c2b551d95abc8f332cdb0ff7d86"

      resource "ffprobe" do
        url "https://ffmpeg.martin-riedl.de/download/linux/arm64/1795204341_9.1/ffprobe.zip"
        sha256 "a1561aa2136bce9f51dac9b13be4480466a3031f82907d551619dcdc3b867ccc"
      end

      resource "ffplay" do
        url "https://ffmpeg.martin-riedl.de/download/linux/arm64/1795204341_9.1/ffplay.zip"
        sha256 "e1305c4d4b69903f51287f166cdbd33201b0e2cdac12e6f430c8974b0605ecd4"
      end
    else
      url "https://ffmpeg.martin-riedl.de/download/linux/amd64/1795205506_9.1/ffmpeg.zip"
      sha256 "707d4fa675932cc310e39e1506ac9224049786119689e345fed1c453a8a0896e"

      resource "ffprobe" do
        url "https://ffmpeg.martin-riedl.de/download/linux/amd64/1795205506_9.1/ffprobe.zip"
        sha256 "5e4c53c9c86d6371027efa83d62c2cea00e02ded0234d8cc952d06c9259e4b33"
      end

      resource "ffplay" do
        url "https://ffmpeg.martin-riedl.de/download/linux/amd64/1795205506_9.1/ffplay.zip"
        sha256 "9e037bb55afdf8360f5fbcff2290e0ecbfc85c4e3da5f8ecac0dffb55b7535b6"
      end
    end
  else
    odie "Unsupported platform: #{OS.report}"
  end

  # Livecheck has to sit after the platform `url` blocks: as the formula's first
  # `url` call the LivecheckUrlSymbol cop rewrites it to `url :stable`, which
  # would leave livecheck comparing the pinned zip against itself. Versions are
  # shared across platforms, so one release history page covers all four builds.
  livecheck do
    url "https://ffmpeg.martin-riedl.de/info/history/macos/arm64/release"
    regex(/>(\d+(?:\.\d+)+)</i)
  end

  def install
    bin.install "ffmpeg"
    resource("ffprobe").stage { bin.install "ffprobe" }
    resource("ffplay").stage { bin.install "ffplay" }
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ffmpeg -version")
    assert_match version.to_s, shell_output("#{bin}/ffprobe -version")
    assert_match version.to_s, shell_output("#{bin}/ffplay -version")

    system bin/"ffmpeg", "-v", "error", "-f", "lavfi", "-i", "testsrc=duration=1:size=64x64:rate=5",
           "-pix_fmt", "yuv420p", "-y", testpath/"sample.mp4"

    codec = shell_output("#{bin}/ffprobe -v error -select_streams v:0 " \
                         "-show_entries stream=codec_name -of csv=p=0 #{testpath}/sample.mp4")
    assert_equal "h264", codec.strip
  end
end
