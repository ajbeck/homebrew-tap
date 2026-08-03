class Scut < Formula
  desc "CLI toolkit for LLM agents, Claude Code hooks, status lines, and formatting"
  homepage "https://github.com/ajbeck/scut"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ajbeck/scut/releases/download/v0.7.0/scut-v0.7.0-darwin-arm64.tar.gz"
      sha256 "c5ad3f08f357196d890e1c8c2aee8a1232ac925e4e64a0cd81f8dff307302b9d"
    end
    on_intel do
      url "https://github.com/ajbeck/scut/releases/download/v0.7.0/scut-v0.7.0-darwin-amd64.tar.gz"
      sha256 "a7df35ea53218c575c899895cd9b4d1fba81bc6397fac529241017a7e250d258"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ajbeck/scut/releases/download/v0.7.0/scut-v0.7.0-linux-arm64.tar.gz"
      sha256 "48dc2f6fb151313ca5edc1d8ddc6354e648e994a8cb6d42930a2b30cf4588afd"
    end
    on_intel do
      url "https://github.com/ajbeck/scut/releases/download/v0.7.0/scut-v0.7.0-linux-amd64.tar.gz"
      sha256 "92dbaa49661e6ef074a3225f76001558f37644c3d9ef73d851281c04e5de8606"
    end
  end

  def install
    bin.install "scut"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/scut version")
  end
end
