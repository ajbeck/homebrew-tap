class Scut < Formula
  desc "CLI toolkit for LLM agents, Claude Code hooks, status lines, and formatting"
  homepage "https://github.com/ajbeck/scut"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ajbeck/scut/releases/download/v0.8.0/scut-v0.8.0-darwin-arm64.tar.gz"
      sha256 "c9f02cb7f7e2b2421e3b6e4c162d8582349218b872716f0e8418576172adab75"
    end
    on_intel do
      url "https://github.com/ajbeck/scut/releases/download/v0.8.0/scut-v0.8.0-darwin-amd64.tar.gz"
      sha256 "b3407aa3cf995fc88d54110459608c9de382442269217aedfc61de58e6d4cbd3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ajbeck/scut/releases/download/v0.8.0/scut-v0.8.0-linux-arm64.tar.gz"
      sha256 "b4b976e9316bb2f46cb20e3b805d0fb68d0efb58ca7b14837c540c446f75a352"
    end
    on_intel do
      url "https://github.com/ajbeck/scut/releases/download/v0.8.0/scut-v0.8.0-linux-amd64.tar.gz"
      sha256 "ba80740ef359aabb5c6d7d23a46b4984daa5e6976a245c4c06ae28149ae2041a"
    end
  end

  def install
    bin.install "scut"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/scut version")
  end
end
