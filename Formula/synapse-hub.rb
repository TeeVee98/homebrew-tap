# SPDX-FileCopyrightText: Copyright (c) 2026 Thế Vị (@TeeVee98). All rights reserved.
# SPDX-License-Identifier: MIT
# Project: Synapse-Hub (https://github.com/TeeVee98/Synapse-Hub)

class SynapseHub < Formula
  desc "Enterprise AI Agent QA Hub: 52 Skills, 11 DoD Quality Gates, SARIF & MCP"
  homepage "https://teevee98.github.io/Synapse-Hub/"
  version "7.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v7.2.0/synapse-macos-arm64"
      sha256 "3b8a11786f28f8cbf49f49f27cdea3edaa4a930399abbb0884677640d72a66f9"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v7.2.0/synapse-macos-x64"
      sha256 "ab935d0920b3b1f20423acef5c06620b0a8f0abd5506bf718b4e9c45f4d42993"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v7.2.0/synapse-linux-arm64"
      sha256 "c31d9c96bc90f72d00dc0addb78ad9b271c3bfd14f838b8df377c829db99507c"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v7.2.0/synapse-linux-x64"
      sha256 "0878854d595bba886f1a07e7a4fe7e7ce44f2cd0673c6a48895882c48cb16ced"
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
