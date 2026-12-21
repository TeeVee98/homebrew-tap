# SPDX-FileCopyrightText: Copyright (c) 2026 Thế Vị (@TeeVee98). All rights reserved.
# SPDX-License-Identifier: MIT
# Project: Synapse-Hub (https://github.com/TeeVee98/Synapse-Hub)

class SynapseHub < Formula
  desc "Enterprise AI Agent QA Hub: 52 Skills, 11 DoD Quality Gates, SARIF & MCP"
  homepage "https://teevee98.github.io/Synapse-Hub/"
  version "6.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v6.0.0/synapse-macos-arm64"
      sha256 "fecbdfcebe7ffb61ac6ddc5d1d3f36512b258f0a3fd84ad50e341de2b1525eca"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v6.0.0/synapse-macos-x64"
      sha256 "501b14eff5b76e46fbaae93821a3be11eabf580b0553fd4893d6542dd4414d5f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v6.0.0/synapse-linux-arm64"
      sha256 "0dfe15db762eba7f27b3b22a344fc53469c0e13ef106ac23261f6d9bc3d8f4fa"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v6.0.0/synapse-linux-x64"
      sha256 "2cddd09605cbe54c08d9f3d36b1c82cf1090281192bd641598186b6a60423db7"
    end
  end

  def install
    binary_name = if OS.mac?
      Hardware::CPU.arm? ? "synapse-macos-arm64" : "synapse-macos-x64"
    else
      Hardware::CPU.arm? ? "synapse-linux-arm64" : "synapse-linux-x64"
    end

    bin.install binary_name => "synapse"
    bin.install_symlink "synapse" => "synapse-hub"
    bin.install_symlink "synapse" => "agent-qa"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/synapse version")
  end
end
