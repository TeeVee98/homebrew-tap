# SPDX-FileCopyrightText: Copyright (c) 2026 Thế Vị (@TeeVee98). All rights reserved.
# SPDX-License-Identifier: MIT
# Project: Synapse-Hub (https://github.com/TeeVee98/Synapse-Hub)

class SynapseHub < Formula
  desc "Enterprise AI Agent QA Hub: 52 Skills, 11 DoD Quality Gates, SARIF & MCP"
  homepage "https://teevee98.github.io/Synapse-Hub/"
  version "10.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v10.2.0/synapse-macos-arm64"
      sha256 "0cf8fbca7bb93a94313923f705cdb4eb29d8e469a64e7b4ef72f7ba9fa5a34b0"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v10.2.0/synapse-macos-x64"
      sha256 "a417ba349ca8163d84db59ccee39f37df072795383e5aa6d208731d8a8be77ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v10.2.0/synapse-linux-arm64"
      sha256 "016a8b9392ee9b21961d5f353e96aac03acaa151dfa12c6e60e0671058d3a0af"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v10.2.0/synapse-linux-x64"
      sha256 "9289a8ba6e06363e75f7411c6475a79ff3529ec7355ef7736cf24320f6090ea1"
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
