class Conforme < Formula
  desc "Sync AI coding agent configuration from any tool to all others"
  homepage "https://github.com/maxgfr/conforme"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/conforme/releases/download/v6.0.5/conforme-macos-arm64"
      sha256 "77c78030be877253a9b815ed75a0f0c450421fe4c463ff86c5467971e0e6455e"
    end

    on_intel do
      url "https://github.com/maxgfr/conforme/releases/download/v6.0.5/conforme-macos-x64"
      sha256 "2a5593a528995fced355baad1d5f002c9a2a61ab3de5ce55c15af2d0b9811bc4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/conforme/releases/download/v6.0.5/conforme-linux-arm64"
      sha256 "33bfdeb5c821f22459a5f86bb3a3f9a8fcf4b02a79bdae3afe56e802fcb3196b"
    end

    on_intel do
      url "https://github.com/maxgfr/conforme/releases/download/v6.0.5/conforme-linux-x64"
      sha256 "ecc399f0f3576e3d1ebe4c3bf7ae989f8c093fe824e1bd8a593be6902ca62a34"
    end
  end

  def install
    binary = Dir["conforme-*"].first

    if binary.nil?
      opoo "No conforme binary found"
      return
    end

    chmod 0755, binary
    bin.install binary => "conforme"
  end

  test do
    assert_match "conforme", shell_output("#{bin}/conforme --help 2>&1")
  end
end
