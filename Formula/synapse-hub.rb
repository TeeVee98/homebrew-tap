# SPDX-FileCopyrightText: Copyright (c) 2026 Thế Vị (@TeeVee98). All rights reserved.
# SPDX-License-Identifier: MIT
# Project: Synapse-Hub (https://github.com/TeeVee98/Synapse-Hub)

class SynapseHub < Formula
  desc "Enterprise AI Agent QA Hub: 51 Skills, 11 DoD Quality Gates, SARIF & MCP"
  homepage "https://teevee98.github.io/Synapse-Hub/"
  version "5.7.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v5.7.4/synapse-macos-arm64"
      sha256 "74e97bf1f751dd861fcb390c69f6355a572378592452b195440a4b1940f84a7d"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v5.7.4/synapse-macos-x64"
      sha256 "152163d0ebb0f643d64dfb2b5b8f8d981821b809698bba0d617b2df8d82615da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v5.7.4/synapse-linux-arm64"
      sha256 "169d9f214c6e90c0ca302b8432c88177614153ad9caaeae926ac0e7b0a05cc72"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v5.7.4/synapse-linux-x64"
      sha256 "1f8825827e16a501ea7aa4304e8d6e84ee220d1b367d3d6b54839f57125d068a"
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
