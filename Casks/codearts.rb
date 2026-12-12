cask "codearts" do
  version "26.12.5"

  # Every build lives in the same directory and differs only in the
  # OS/architecture suffix.
  base_url = "https://codearts-agent-obs-cdn.huaweicloud.com/codearts/cli_tui/latest/codearts-install-#{version}"

  on_macos do
    on_arm do
      sha256 "b2b9f9948a0d3bd8c3201966366ddf22852589ef0fcd6cbe06af2690f719bcef"
      url "#{base_url}-darwin-arm64.tar.gz"
    end

    on_intel do
      if Hardware::CPU.avx2?
        sha256 "e3034e7439f116b5b206f8870de3e706adff2b8466bef67f56a1918bcfc6a3ce"
        url "#{base_url}-darwin-x64.tar.gz"
      else
        sha256 "d2ffe2ba08bd1ab98351864d40ed3d255d819af4b36639a8cbbeff8e4ac82ce2"
        url "#{base_url}-darwin-x64-baseline.tar.gz"
      end
    end
    depends_on macos: :ventura
  end
  on_linux do
    on_arm do
      sha256 "a823126a6b20ab74e15f1c897abf6054c5a55a8f63d832e36859c03c3fb63db4"
      url "#{base_url}-linux-arm64.tar.gz"
    end
    on_intel do
      if Hardware::CPU.avx2?
        sha256 "e1b45712e639599771f41e984b7e1ac45348d6ff8a1439c5e070adbed8722dd6"
        url "#{base_url}-linux-x64.tar.gz"
      else
        sha256 "5304a34152fe8c6353d158aa4fa8accdb600870343ef02bad8fd236b3911c80e"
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
