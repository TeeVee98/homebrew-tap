# SPDX-FileCopyrightText: Copyright (c) 2026 Thế Vị (@TeeVee98). All rights reserved.
# SPDX-License-Identifier: MIT
# Project: Synapse-Hub (https://github.com/TeeVee98/Synapse-Hub)

class SynapseHub < Formula
  desc "Enterprise AI Agent QA Hub: 52 Skills, 11 DoD Quality Gates, SARIF & MCP"
  homepage "https://teevee98.github.io/Synapse-Hub/"
  version "10.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v10.3.1/synapse-macos-arm64"
      sha256 "09ba1a1f2ec3b28944db08554690579f5a7b0ba6f2fa93ed290cec51c1490f50"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v10.3.1/synapse-macos-x64"
      sha256 "f55773686bfc42a07d1c0c3371d6739b9f75044535fbd666ac1006973a0c0dda"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v10.3.1/synapse-linux-arm64"
      sha256 "aabcbf21b557f4f41dd1759260bc1e5a50e16e00cb7dbe2d0d6c10fcc36d8ccf"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v10.3.1/synapse-linux-x64"
      sha256 "53f3d9db0a5c824a1eb7938b44ce06224d818500689bf58a70e1005cd8939bdd"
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
