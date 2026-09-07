class Scut < Formula
  desc "CLI toolkit for LLM agents, Claude Code hooks, status lines, and formatting"
  homepage "https://github.com/ajbeck/scut"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ajbeck/scut/releases/download/v0.9.0/scut-v0.9.0-darwin-arm64.tar.gz"
      sha256 "e33de8a20e5183c102becb2a4f19803490d2156cdb474b916e38979120f33032"
    end
    on_intel do
      url "https://github.com/ajbeck/scut/releases/download/v0.9.0/scut-v0.9.0-darwin-amd64.tar.gz"
      sha256 "7980c29517bda3c258a67c5b90be310163da48115d7d73e95ee32f5101bec7a3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ajbeck/scut/releases/download/v0.9.0/scut-v0.9.0-linux-arm64.tar.gz"
      sha256 "a8ec0891fe3c7ad86a3fffd9792c413818288f2358a5da535e0d7720676636f6"
    end
    on_intel do
      url "https://github.com/ajbeck/scut/releases/download/v0.9.0/scut-v0.9.0-linux-amd64.tar.gz"
      sha256 "d6a0a0a4069808c6a1b250dc2ffced3b755d81230e48807efe4f6f985b0ce3bc"
    end
  end

  def install
    bin.install "scut"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/scut version")
  end
end
