# SPDX-FileCopyrightText: Copyright (c) 2026 Thế Vị (@TeeVee98). All rights reserved.
# SPDX-License-Identifier: MIT
# Project: Synapse-Hub (https://github.com/TeeVee98/Synapse-Hub)

class SynapseHub < Formula
  desc "Enterprise AI Agent QA Hub: 51 Skills, 11 DoD Quality Gates, SARIF & MCP"
  homepage "https://teevee98.github.io/Synapse-Hub/"
  version "5.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v5.11.0/synapse-macos-arm64"
      sha256 "2899f1e67d4606d5502816f922adaf159023d03c0c2921e20468df438a4056f8"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v5.11.0/synapse-macos-x64"
      sha256 "3b8af41581f340f075a89e0702100ace6496d22313699597d3ad461455b80e0c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v5.11.0/synapse-linux-arm64"
      sha256 "9d1acd73dc9ec62055e8b16cfe6b1f1ce67125c41e1d269361f1121cc6715b0e"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v5.11.0/synapse-linux-x64"
      sha256 "8a862a1179e5b7000719329da0d771ef50d21547b1bb59936c988beb9ae93a31"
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
