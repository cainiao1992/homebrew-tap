cask "codearts" do
  version "26.11.33"

  on_macos do
    on_arm do
      sha256 "bc1fc2db6c5212cf748ba2dd13e1aa0b2502b3e1d7a353f3bf29f5ae6147b3f4"
      url "https://codearts-agent-obs-cdn.huaweicloud.com/codearts/cli_tui/latest/codearts-install-#{version}-darwin-arm64.tar.gz"
    end

    on_intel do
      if Hardware::CPU.avx2?
        url "https://codearts-agent-obs-cdn.huaweicloud.com/codearts/cli_tui/latest/codearts-install-#{version}-darwin-x64.tar.gz"
        sha256 "2db9a295c803de4c9ad14b92a5206faa79a122d9600be3b7bb129ec855decb93"
      else
        url "https://codearts-agent-obs-cdn.huaweicloud.com/codearts/cli_tui/latest/codearts-install-#{version}-darwin-x64-baseline.tar.gz"
        sha256 "194fc2b8761af466d72d18bcdca21a3765f1dcc2af0bb162367b32e959bb2bd3"
      end
    end
    depends_on macos: :ventura
  end
  on_linux do
    on_arm do
      sha256 "b4e13205d020c062c1f559d6b10c5ffac73e9749eae34e2d9abecf565cc67910"
      url "https://codearts-agent-obs-cdn.huaweicloud.com/codearts/cli_tui/latest/codearts-install-#{version}-linux-arm64.tar.gz"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://codearts-agent-obs-cdn.huaweicloud.com/codearts/cli_tui/latest/codearts-install-#{version}-linux-x64.tar.gz"
        sha256 "92c147ddb40deec86af693445518eb83d636153aca0f93239b8973a9dd77bc5e"
      else
        url "https://codearts-agent-obs-cdn.huaweicloud.com/codearts/cli_tui/latest/codearts-install-#{version}-linux-x64-baseline.tar.gz"
        sha256 "bb30c86deb8b67645a88c09afaad589f931bc1cb3390dc56048ec6dda59cfebd"
      end
    end
  end

  name "CodeArts"
  desc "Agentic coding CLI and TUI for Huawei Cloud CodeArts Doer"
  homepage "https://codearts.huaweicloud.com/"

  livecheck do
    url "https://cnnorth4-cloudide-marketplace.obs.cn-north-4.myhuaweicloud.com/codearts/cli_tui/install_script/codearts_cli_versioninfo_v1.0.json"
    regex(/codearts-install-(\d+(?:\.\d+)+)-/i)
  end

  command_wrapper "codearts", executable: "#{staged_path}/codearts"
  generate_completions_from_executable "#{staged_path}/codearts", "completion"

  preflight_steps do
    mkdir_p "bin"
    move "agentkernel", "bin/codearts"
    set_permissions "codearts", "0755"
    set_permissions "bin/codearts", "0755"
  end

  zap trash: "~/.codeartsdoer"
end
