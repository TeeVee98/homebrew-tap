# SPDX-FileCopyrightText: Copyright (c) 2026 Thế Vị (@TeeVee98). All rights reserved.
# SPDX-License-Identifier: MIT
# Project: Synapse-Hub (https://github.com/TeeVee98/Synapse-Hub)

class SynapseHub < Formula
  desc "Enterprise AI Agent QA Hub: 52 Skills, 11 DoD Quality Gates, SARIF & MCP"
  homepage "https://teevee98.github.io/Synapse-Hub/"
  version "10.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v10.0.0/synapse-macos-arm64"
      sha256 "28f79d0aad197860443a8564fcb15ddc5bf78601e18837d69ed82709d860358c"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v10.0.0/synapse-macos-x64"
      sha256 "85eeca9e5538a74e3253c5fd4249d2c886174b8271bbc3b615de7a5866a6f878"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v10.0.0/synapse-linux-arm64"
      sha256 "019da4f40af6efac5ecca302742aa0d12a5a35f8feb7487bc284d95a5f2bc30a"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v10.0.0/synapse-linux-x64"
      sha256 "6483d5b4aa6ee89a3941148f85f68e20a30497a70cfcba8673783654313be684"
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
