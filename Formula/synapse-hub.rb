# SPDX-FileCopyrightText: Copyright (c) 2026 Thế Vị (@TeeVee98). All rights reserved.
# SPDX-License-Identifier: MIT
# Project: Synapse-Hub (https://github.com/TeeVee98/Synapse-Hub)

class SynapseHub < Formula
  desc "Enterprise AI Agent QA Hub: 52 Skills, 11 DoD Quality Gates, SARIF & MCP"
  homepage "https://teevee98.github.io/Synapse-Hub/"
  version "10.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v10.4.2/synapse-macos-arm64"
      sha256 "3a47e9da0e9913a1dd7ce1666dec5d833ca98af04f8848c9d9d09d86a9fad5b6"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v10.4.2/synapse-macos-x64"
      sha256 "0b56bb5ba728cf53617d42dbec180598671795b4c924eb338dc0f611eed24f0f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v10.4.2/synapse-linux-arm64"
      sha256 "b6dc3adcdc27944744cd6a248cea7e849766fb76ff74a0d10a7ac8d6f912a220"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v10.4.2/synapse-linux-x64"
      sha256 "766b261bea8a7e6590364965e48aaa5a3fd0acc48091de8cdeb2e0037664229d"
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
