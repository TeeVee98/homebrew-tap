# SPDX-FileCopyrightText: Copyright (c) 2026 Thế Vị (@TeeVee98). All rights reserved.
# SPDX-License-Identifier: MIT
# Project: Synapse-Hub (https://github.com/TeeVee98/Synapse-Hub)

class SynapseHub < Formula
  desc "Enterprise AI Agent QA Hub: 51 Skills, 11 DoD Quality Gates, SARIF & MCP"
  homepage "https://teevee98.github.io/Synapse-Hub/"
  version "5.9.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v5.9.3/synapse-macos-arm64"
      sha256 "00f01ad110403fd522f65aabbdf1828fddd3a819f9e7dc4a32d1a31935ecfafc"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v5.9.3/synapse-macos-x64"
      sha256 "ef11abe407f9e33c653a6e1f7947b6241b4a9c1ce562653d147a489e73f8fd75"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v5.9.3/synapse-linux-arm64"
      sha256 "370dbff617ec723db2b1558d4cfa9975f7ee1b82aefef2b83a0feac6a252a200"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v5.9.3/synapse-linux-x64"
      sha256 "fa8c925cc13933046f138a95d8c6aba4af478c15272e7fa8305841c58a7a238c"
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
