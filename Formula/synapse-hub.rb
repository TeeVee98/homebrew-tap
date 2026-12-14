# SPDX-FileCopyrightText: Copyright (c) 2026 Thế Vị (@TeeVee98). All rights reserved.
# SPDX-License-Identifier: MIT
# Project: Synapse-Hub (https://github.com/TeeVee98/Synapse-Hub)

class SynapseHub < Formula
  desc "Enterprise AI Agent QA Hub: 51 Skills, 11 DoD Quality Gates, SARIF & MCP"
  homepage "https://teevee98.github.io/Synapse-Hub/"
  version "5.8.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v5.8.1/synapse-macos-arm64"
      sha256 "3c680410608617c877eecfa30147a7744e529f4e11d8bcad6dee4ad6d4c20443"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v5.8.1/synapse-macos-x64"
      sha256 "032841930f131521cc792e5ca6eb0077ce5bf61ca735dc2e94bbba7ee3c63db6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v5.8.1/synapse-linux-arm64"
      sha256 "66db9bb7301e6635a068104095a955f03118fae256966564d14e5d8ff8592253"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v5.8.1/synapse-linux-x64"
      sha256 "761d5e2a44802af25ba8e2cb9207fcdae598abf6c70084b710f34b2c77514a66"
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
