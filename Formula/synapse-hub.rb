# SPDX-FileCopyrightText: Copyright (c) 2026 Thế Vị (@TeeVee98). All rights reserved.
# SPDX-License-Identifier: MIT
# Project: Synapse-Hub (https://github.com/TeeVee98/Synapse-Hub)

class SynapseHub < Formula
  desc "Enterprise AI Agent QA Hub: 52 Skills, 11 DoD Quality Gates, SARIF & MCP"
  homepage "https://teevee98.github.io/Synapse-Hub/"
  version "6.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v6.0.1/synapse-macos-arm64"
      sha256 "ebac2c1a185a2a208571c136972fdc3b5b57b26dc82704f8c609b1706655ef05"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v6.0.1/synapse-macos-x64"
      sha256 "1e3d8bd8fef6a22cc8d88669f0429d40563e034a1bc1ab4f2dde9aadfc5e012b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v6.0.1/synapse-linux-arm64"
      sha256 "491e02905f420a676988ae16d4e980eff9a4a1cd740777bc7069c3e45b5bf03b"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v6.0.1/synapse-linux-x64"
      sha256 "d70b34f86f0c3f82d40238a3f908d40dc189767686160d82eac38b4cb03a2a3f"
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
