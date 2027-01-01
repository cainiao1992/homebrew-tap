cask "jpexs-decompiler" do
  version "26.7.0"
  sha256 "08bbd8b69d9196935c91e651924e519e0ea2707b956997fe26d81f112742b2b5"

  url "https://github.com/jindrapetrik/jpexs-decompiler/releases/download/version#{version}/ffdec_#{version}_macosx.zip"
  name "JPEXS Free Flash Decompiler"
  desc "Open-source Flash SWF decompiler and editor"
  homepage "https://github.com/jindrapetrik/jpexs-decompiler"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  depends_on :macos

  app "FFDec.app"
end
