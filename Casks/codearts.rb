cask "codearts" do
  version "26.12.8.5"

  # Every build lives in the same directory and differs only in the
  # OS/architecture suffix.
  base_url = "https://codearts-agent-obs-cdn.huaweicloud.com/codearts/cli_tui/latest/codearts-install-#{version}"

  on_macos do
    on_arm do
      sha256 "3eb67e1c9c3821d936a51659968d4b55dd766288904b73ead87e2b7874946090"
      url "#{base_url}-darwin-arm64.tar.gz"
    end

    on_intel do
      if Hardware::CPU.avx2?
        sha256 "59e76676353c84d2f7ea3b857291552a41215c22857932c16011dc9b0bd0b191"
        url "#{base_url}-darwin-x64.tar.gz"
      else
        sha256 "aac98c98094f6ec297fa20fc9013650ece15582e2482e577ae74d1fd5c20432f"
        url "#{base_url}-darwin-x64-baseline.tar.gz"
      end
    end
    depends_on macos: :ventura
  end
  on_linux do
    on_arm do
      sha256 "32970c4d55786c9efa8060301a1ca086c82400bdd4de0c4e64b0fd4f2b1b9517"
      url "#{base_url}-linux-arm64.tar.gz"
    end
    on_intel do
      if Hardware::CPU.avx2?
        sha256 "c219c628443022706767f13d51e63edbb1440034a67b9648c415dbc915b02a84"
        url "#{base_url}-linux-x64.tar.gz"
      else
        sha256 "b38348fa1f292b2eccb6f496518d4e7e61d0700eae282dd7f9f3c1f15aebb043"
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
