class Scut < Formula
  desc "CLI toolkit for LLM agents, Claude Code hooks, status lines, and formatting"
  homepage "https://github.com/ajbeck/scut"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ajbeck/scut/releases/download/v0.6.0/scut-v0.6.0-darwin-arm64.tar.gz"
      sha256 "18899d2bca4c85e68fd8138ccbd04323cee0f2545f276735c3fc5f8b818b3e6d"
    end
    on_intel do
      url "https://github.com/ajbeck/scut/releases/download/v0.6.0/scut-v0.6.0-darwin-amd64.tar.gz"
      sha256 "d6d830d254362459725c417a6238493cfbd42f96f0dfd136721ff517fba83374"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ajbeck/scut/releases/download/v0.6.0/scut-v0.6.0-linux-arm64.tar.gz"
      sha256 "c4e30af8c2bea61cefad1dc69328805fe187d7db28266bf2928e1ad42aa32f13"
    end
    on_intel do
      url "https://github.com/ajbeck/scut/releases/download/v0.6.0/scut-v0.6.0-linux-amd64.tar.gz"
      sha256 "4fd349ac735e94562dc6f8c728edca1ebcb8a807ebb38f83594cce9855244549"
    end
  end

  def install
    bin.install "scut"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/scut version")
  end
end
