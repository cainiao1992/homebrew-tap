cask "codearts" do
  version "26.12.7.7"

  # Every build lives in the same directory and differs only in the
  # OS/architecture suffix.
  base_url = "https://codearts-agent-obs-cdn.huaweicloud.com/codearts/cli_tui/latest/codearts-install-#{version}"

  on_macos do
    on_arm do
      sha256 "981bd1d133ea44e500a2f6b5a1dbff4ed004942669339103078cf24293fc40f4"
      url "#{base_url}-darwin-arm64.tar.gz"
    end

    on_intel do
      if Hardware::CPU.avx2?
        sha256 "e12b11d14f5d45108f10c53bdf9340cbcb6f65983cb3bba0112e4c74c8ed9c2a"
        url "#{base_url}-darwin-x64.tar.gz"
      else
        sha256 "e791aaa84a1a2783ee8d4561927031b204859eb3d900420dd0e3d610bea82603"
        url "#{base_url}-darwin-x64-baseline.tar.gz"
      end
    end
    depends_on macos: :ventura
  end
  on_linux do
    on_arm do
      sha256 "266b8379c77f7e36c46bae655faa68bade80d3925f025eb420349a11be2f9705"
      url "#{base_url}-linux-arm64.tar.gz"
    end
    on_intel do
      if Hardware::CPU.avx2?
        sha256 "e62fb5367d37e2c7e3a09807d968768f6d1bc37273ca8d52557128453df94ee3"
        url "#{base_url}-linux-x64.tar.gz"
      else
        sha256 "2c23be8d5adb101653d1827727caada4cbe7b2de4cccd5c1635cecefa8e951fa"
        url "#{base_url}-linux-x64-baseline.tar.gz"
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
