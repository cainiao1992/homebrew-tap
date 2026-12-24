cask "apkstudio" do
  version "7.0.1"
  sha256 arm:          "aab25b61d225254c57d43a42b06f329c1672b26f9de90dbee6ce60dce2ade63c",
         x86_64_linux: "46062126ffd7f08b7272b655d08bde25ac83889da88631a4716b9ebe42e6a57e"

  on_macos do
    # Upstream dropped the Intel build in 7.0.0.
    url "https://github.com/vaibhavpandeyvpz/apkstudio/releases/download/v#{version}/ApkStudio-macOS-arm64.dmg"

    depends_on arch: :arm64

    app "APK Studio.app"
  end
  on_linux do
    url "https://github.com/vaibhavpandeyvpz/apkstudio/releases/download/v#{version}/ApkStudio-Linux-x64.AppImage"

    depends_on arch: :x86_64

    binary "ApkStudio-Linux-x64.AppImage", target: "apkstudio"
  end

  name "Apk Studio"
  desc "Cross-platform Qt IDE for reverse-engineering Android application packages"
  homepage "https://github.com/vaibhavpandeyvpz/apkstudio"

  livecheck do
    url :homepage
    strategy :github_latest
  end
end
