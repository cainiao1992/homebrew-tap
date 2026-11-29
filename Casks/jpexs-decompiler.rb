cask "jpexs-decompiler" do
  version "26.6.0"
  sha256 "66122196c6c0587de401d0fdffa4e70a4ed2968bf2221e8ed25884f5ebbae819"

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
