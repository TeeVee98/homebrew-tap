# SPDX-FileCopyrightText: Copyright (c) 2026 Thế Vị (@TeeVee98). All rights reserved.
# SPDX-License-Identifier: MIT
# Project: Synapse-Hub (https://github.com/TeeVee98/Synapse-Hub)

class SynapseHub < Formula
  desc "Enterprise AI Agent QA Hub: 52 Skills, 11 DoD Quality Gates, SARIF & MCP"
  homepage "https://teevee98.github.io/Synapse-Hub/"
  version "6.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v6.1.0/synapse-macos-arm64"
      sha256 "41bc8d1e65084e14991d5818d1b145ce17f2da5558f37be3bc0d5af9607bbb28"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v6.1.0/synapse-macos-x64"
      sha256 "168ff45a2494640847a092eb5e639916cea70c06a4f496ae003ae4964d82e1d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v6.1.0/synapse-linux-arm64"
      sha256 "e5206f2959b8e9ec4a5d8be47b041343f1238461908847d57491f8cc36ef4aa0"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v6.1.0/synapse-linux-x64"
      sha256 "4b1f8eef46bde8ef45200df7ac0cf700e0d9241ab999379643de462c2f538a38"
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
