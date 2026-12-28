class PlantumlNative < Formula
  desc "Generate diagrams from textual description"
  homepage "https://plantuml.com/"
  license "LGPL-3.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/plantuml/plantuml/releases/download/v1.2026.10/native-plantuml-macos-arm64-1.2026.10.zip"
      sha256 "2048ee3fcaa99e43db4ff5e242b06ee9c0346c047f4649eec61fcf6f68b72372"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/plantuml/plantuml/releases/download/v1.2026.10/native-plantuml-linux-arm64-1.2026.10.zip"
      sha256 "ea47dd16801b249cf27a641acae507eae9398fcaa1794d94095f2da2c7ffc48a"
    end

    on_intel do
      url "https://github.com/plantuml/plantuml/releases/download/v1.2026.10/native-plantuml-linux-amd64-1.2026.10.zip"
      sha256 "ff48ceb0e2c01d80fa96f09d44c84c00f9b8625f711ccc64cd34de57742ba801"
    end
  end

  def install
    if OS.linux?
      libexec.install Dir["*"]
      bin.write_exec_script libexec/"plantuml"
    else
      bin.install "plantuml"
    end
  end

  test do
    output = pipe_output("#{bin}/plantuml -pipe -tsvg", "@startuml\nAlice -> Bob: Hi\n@enduml\n")
    assert_match version.to_s, output
    assert_match "<svg", output
  end
end
