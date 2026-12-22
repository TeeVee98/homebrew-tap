# SPDX-FileCopyrightText: Copyright (c) 2026 Thế Vị (@TeeVee98). All rights reserved.
# SPDX-License-Identifier: MIT
# Project: Synapse-Hub (https://github.com/TeeVee98/Synapse-Hub)

class SynapseHub < Formula
  desc "Enterprise AI Agent QA Hub: 52 Skills, 11 DoD Quality Gates, SARIF & MCP"
  homepage "https://teevee98.github.io/Synapse-Hub/"
  version "7.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v7.0.0/synapse-macos-arm64"
      sha256 "389d265e282b1cbd9a03b142ed572e2cc790fa71143dba46b01ac335dce77c09"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v7.0.0/synapse-macos-x64"
      sha256 "68481bf2ab9b06852c1960f50255a6789d6307bde2e3bdcc8d506837a7ca8060"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v7.0.0/synapse-linux-arm64"
      sha256 "01a7fa9aaf7308542b08c81226c312c4855893f5b2a07244be8389380073fdd2"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v7.0.0/synapse-linux-x64"
      sha256 "68528301bc8eda8bea363ce30335ef947a218b683bd1c860a19dfed5a5dea232"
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
