# SPDX-FileCopyrightText: Copyright (c) 2026 Thế Vị (@TeeVee98). All rights reserved.
# SPDX-License-Identifier: MIT
# Project: Synapse-Hub (https://github.com/TeeVee98/Synapse-Hub)

class SynapseHub < Formula
  desc "Enterprise AI Agent QA Hub: 52 Skills, 11 DoD Quality Gates, SARIF & MCP"
  homepage "https://teevee98.github.io/Synapse-Hub/"
  version "10.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v10.5.1/synapse-macos-arm64"
      sha256 "602f2991d5780059378cbbfdbc6f6ee5ea7a7b6e8a04294b9c19dd36df2dd606"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v10.5.1/synapse-macos-x64"
      sha256 "eb3f0a8709e5a56a52b9b17d10929f89fd19ae39053ea97ae021f06e26951d2d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v10.5.1/synapse-linux-arm64"
      sha256 "fe9d28d836d8bb93577b630050d74ec0ef249aa47664c5793ba13beab5c9088c"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v10.5.1/synapse-linux-x64"
      sha256 "8846825b58ef8213dfc6a0337fadff61350ddc56cb5994fce356b5b3b051cf64"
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
