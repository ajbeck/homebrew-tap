class Scut < Formula
  desc "CLI toolkit for LLM agents, Claude Code hooks, status lines, and formatting"
  homepage "https://github.com/ajbeck/scut"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ajbeck/scut/releases/download/v0.5.0/scut-v0.5.0-darwin-arm64.tar.gz"
      sha256 "b1dcb861c94dcdc2f1a34084e61f15b6c4bedb0f2d76a0f42992a94965e3ce1e"
    end
    on_intel do
      url "https://github.com/ajbeck/scut/releases/download/v0.5.0/scut-v0.5.0-darwin-amd64.tar.gz"
      sha256 "9ccaed00717e92d2b3471a331b4195ebd08455c59f7bb83994e8a8e4f2f16919"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ajbeck/scut/releases/download/v0.5.0/scut-v0.5.0-linux-arm64.tar.gz"
      sha256 "2585eea6387770bb3a0340ff125bfd52f10a69a3a9eb0c7d721676cc173582c0"
    end
    on_intel do
      url "https://github.com/ajbeck/scut/releases/download/v0.5.0/scut-v0.5.0-linux-amd64.tar.gz"
      sha256 "d1d1fb16456277a9d299ef46f739d008fa991c19155c7fc07dd6462099f8b445"
    end
  end

  def install
    bin.install "scut"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/scut version")
  end
end
