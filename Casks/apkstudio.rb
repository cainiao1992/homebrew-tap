cask "apkstudio" do
  version "6.4.0"
  sha256 intel:        "05e1fee0a0b05a3c2863d93b7e5f54c633a76ee131d81522f11d92e7b4ed6929",
         x86_64_linux: "dea24c8d820b94f959379393351605e4dee96fced7139b49de45210ebd14e9c9"

  on_macos do
    url "https://github.com/vaibhavpandeyvpz/apkstudio/releases/download/v#{version}/ApkStudio-macOS-x64.dmg"

    depends_on arch: :x86_64

    app "APK Studio.app"

    caveats do
      requires_rosetta
    end
  end
  on_linux do
    url "https://github.com/vaibhavpandeyvpz/apkstudio/releases/download/v#{version}/ApkStudio-v#{version}-x86_64.AppImage"

    depends_on arch: :x86_64

    binary "ApkStudio-v#{version}-x86_64.AppImage", target: "apkstudio"
  end

  name "Apk Studio"
  desc "Cross-platform Qt IDE for reverse-engineering Android application packages"
  homepage "https://github.com/vaibhavpandeyvpz/apkstudio"

  livecheck do
    url :url
    strategy :github_latest
  end
end
