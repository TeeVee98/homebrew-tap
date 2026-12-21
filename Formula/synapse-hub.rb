# SPDX-FileCopyrightText: Copyright (c) 2026 Thế Vị (@TeeVee98). All rights reserved.
# SPDX-License-Identifier: MIT
# Project: Synapse-Hub (https://github.com/TeeVee98/Synapse-Hub)

class SynapseHub < Formula
  desc "Enterprise AI Agent QA Hub: 51 Skills, 11 DoD Quality Gates, SARIF & MCP"
  homepage "https://teevee98.github.io/Synapse-Hub/"
  version "5.14.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v5.14.0/synapse-macos-arm64"
      sha256 "e9c91175579ac877cc2c1a050ae758010516c2dc540fe874171c3ffa9ef71370"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v5.14.0/synapse-macos-x64"
      sha256 "0fe0482771ce8316f35bf5dc8a0db0842dddbc9db50f7a8ea2316b6dd4c34400"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v5.14.0/synapse-linux-arm64"
      sha256 "b760c5ed832a9469579c83f6f36694d6521cf4e12a49f3f9573ee37caadf0173"
    end

    on_intel do
      url "https://github.com/TeeVee98/Synapse-Hub/releases/download/v5.14.0/synapse-linux-x64"
      sha256 "2e7cf685300c02d88df494e6072b7775a36ce68399f4d9cf58431dbbf15dd8ff"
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
