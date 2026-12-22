# SPDX-FileCopyrightText: Copyright (c) 2026 Thế Vị (@TeeVee98). All rights reserved.
# SPDX-License-Identifier: MIT
# Project: Synapse-Hub (https://github.com/TeeVee98/Synapse-Hub)

class SynapseHub < Formula
  desc "Enterprise AI Agent QA Hub: 52 Skills, 11 DoD Quality Gates, SARIF & MCP"
  homepage "https://teevee98.github.io/Synapse-Hub/"
  version "7.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v7.5.0/synapse-macos-arm64"
      sha256 "794f8c5b39d54a4fd076274720f292777f27e1ee296b216b7919e28785b1a971"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v7.5.0/synapse-macos-x64"
      sha256 "dd67b820984a54011e730433c2204bc1ba9abe40874ca9babfd1964eee94a1e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v7.5.0/synapse-linux-arm64"
      sha256 "979732f58d4738fca27e781e9bb36c9cc9f6f82c600aa8047892a1565345613e"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v7.5.0/synapse-linux-x64"
      sha256 "5a51784335670ff01183c4114827695402561c8eaf2a2994ca719a280ee4f1b2"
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
