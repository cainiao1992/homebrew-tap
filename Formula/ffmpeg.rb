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
      url "https://ffmpeg.martin-riedl.de/download/macos/arm64/1789931890_9.0.2/ffmpeg.zip"
      sha256 "c8ed4c4e6978a03c485edbfe4e0a5dc2380f8a30bba5150531b31b094492d924"

      resource "ffprobe" do
        url "https://ffmpeg.martin-riedl.de/download/macos/arm64/1789931890_9.0.2/ffprobe.zip"
        sha256 "fcbe839537485eaee7a7a8bc5cbc0f90d53617e80943e8a5b2e31cb851197ea6"
      end

      resource "ffplay" do
        url "https://ffmpeg.martin-riedl.de/download/macos/arm64/1789931890_9.0.2/ffplay.zip"
        sha256 "68e4bbec42ff060af82edb6406e04d9492920f98ff14cf0ef0a7ed70760acae8"
      end
    else
      url "https://ffmpeg.martin-riedl.de/download/macos/amd64/1789931006_9.0.2/ffmpeg.zip"
      sha256 "7c6b4125b191cbf773832dc51f424cf2b6bb7da43007d1e066f95909e47cacd4"

      resource "ffprobe" do
        url "https://ffmpeg.martin-riedl.de/download/macos/amd64/1789931006_9.0.2/ffprobe.zip"
        sha256 "2322438ed2f6319a691291b247d09c69dcaa3a982460d1f269a7e1af335cfdfd"
      end

      resource "ffplay" do
        url "https://ffmpeg.martin-riedl.de/download/macos/amd64/1789931006_9.0.2/ffplay.zip"
        sha256 "8c64d2bbd884e533f25e30aacff3f637cd298213a083ef900de667fa91e22ada"
      end
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://ffmpeg.martin-riedl.de/download/linux/arm64/1789931697_9.0.2/ffmpeg.zip"
      sha256 "93a76ae90db5474eecdf951a729857c64f3de23567228d6a7d5e6e8e3cd1021b"

      resource "ffprobe" do
        url "https://ffmpeg.martin-riedl.de/download/linux/arm64/1789931697_9.0.2/ffprobe.zip"
        sha256 "bcbe80fb741c180083327afaf5434812e006b33cacde2016b9aeaf6936128330"
      end

      resource "ffplay" do
        url "https://ffmpeg.martin-riedl.de/download/linux/arm64/1789931697_9.0.2/ffplay.zip"
        sha256 "1c4728fdf0e3a6ec82f0050cc9a163386f90470a25aa90898ddfd6a6b0df5445"
      end
    else
      url "https://ffmpeg.martin-riedl.de/download/linux/amd64/1789931100_9.0.2/ffmpeg.zip"
      sha256 "fa8ecf4abbd290d98f7d188b8649cc6b391ae209a98452be955a15aab1909d7f"

      resource "ffprobe" do
        url "https://ffmpeg.martin-riedl.de/download/linux/amd64/1789931100_9.0.2/ffprobe.zip"
        sha256 "3f428c49070be3d24ec338602b76d412e401ffcb8a5641ef0e729181a232fc32"
      end

      resource "ffplay" do
        url "https://ffmpeg.martin-riedl.de/download/linux/amd64/1789931100_9.0.2/ffplay.zip"
        sha256 "a832bfe6ddff3a7e5ece8b785e3887c791bf3a36463901c009733ee8e896312d"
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
