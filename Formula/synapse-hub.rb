# SPDX-FileCopyrightText: Copyright (c) 2026 Thế Vị (@TeeVee98). All rights reserved.
# SPDX-License-Identifier: MIT
# Project: Synapse-Hub (https://github.com/TeeVee98/Synapse-Hub)

class SynapseHub < Formula
  desc "Enterprise AI Agent QA Hub: 52 Skills, 11 DoD Quality Gates, SARIF & MCP"
  homepage "https://teevee98.github.io/Synapse-Hub/"
  version "7.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v7.1.0/synapse-macos-arm64"
      sha256 "651401ffb9390d7c87f0f1bede0da71d160da18a3d25df17f6d59e2349b8cb32"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v7.1.0/synapse-macos-x64"
      sha256 "655938fdaeb89c5477f871d8392c9e4110c2323ae3970c3b77644d29ae0ebfee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v7.1.0/synapse-linux-arm64"
      sha256 "f7ebd0fa88fc4a820a85755172343a9eb2612a5b2dd9e3221eea75f9ec51b50f"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v7.1.0/synapse-linux-x64"
      sha256 "609adbed60b30374267c23f73271cc7b3d06f0f4a41565976f7763b079ba6722"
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
