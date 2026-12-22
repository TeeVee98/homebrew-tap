# SPDX-FileCopyrightText: Copyright (c) 2026 Thế Vị (@TeeVee98). All rights reserved.
# SPDX-License-Identifier: MIT
# Project: Synapse-Hub (https://github.com/TeeVee98/Synapse-Hub)

class SynapseHub < Formula
  desc "Enterprise AI Agent QA Hub: 52 Skills, 11 DoD Quality Gates, SARIF & MCP"
  homepage "https://teevee98.github.io/Synapse-Hub/"
  version "7.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v7.3.0/synapse-macos-arm64"
      sha256 "9e756cf728b0c510be2812840ed706067abfdd64d719543b291afadf16e8a2dc"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v7.3.0/synapse-macos-x64"
      sha256 "be7ecfac2d38f8c6ffa058f5b135a523dd61f8db6dba730b8ec62c686442e78a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v7.3.0/synapse-linux-arm64"
      sha256 "715615da305db0671667306612ad3954e01ac4c35757cf5e24a425ab6eb25078"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v7.3.0/synapse-linux-x64"
      sha256 "f5e8acbefe5d98c63e25ae09d7fa0d84a88b29a7df5ec48679a1cc171fcec1ed"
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
