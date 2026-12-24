# SPDX-FileCopyrightText: Copyright (c) 2026 Thế Vị (@TeeVee98). All rights reserved.
# SPDX-License-Identifier: MIT
# Project: Synapse-Hub (https://github.com/TeeVee98/Synapse-Hub)

class SynapseHub < Formula
  desc "Enterprise AI Agent QA Hub: 52 Skills, 11 DoD Quality Gates, SARIF & MCP"
  homepage "https://teevee98.github.io/Synapse-Hub/"
  version "9.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v9.1.2/synapse-macos-arm64"
      sha256 "6cfbb8dc8f1384a19afe918eff49cda06fae1d32cd5ad1af74a194ea24db4a6f"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v9.1.2/synapse-macos-x64"
      sha256 "4b26fd167b73fbcae54d746e654bfd4e0320d5fe83793f5049fcfb9681ddbdd9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v9.1.2/synapse-linux-arm64"
      sha256 "bb779255b7c3863769348693a7a32d72e09eeb0aa77695e45017bc3e486c43c9"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v9.1.2/synapse-linux-x64"
      sha256 "d847bf092b211687edb776a2d5ffdb06d6936301cfb82d393f89eda9fe3e6e9d"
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
