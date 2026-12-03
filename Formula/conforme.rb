class Conforme < Formula
  desc "Sync AI coding agent configuration from any tool to all others"
  homepage "https://github.com/maxgfr/conforme"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/conforme/releases/download/v6.0.0/conforme-macos-arm64"
      sha256 "b60f26a6c2da547405493d3c91c11ee2d7e14dfcd4fe1074eb9d60e918c9cfb4"
    end

    on_intel do
      url "https://github.com/maxgfr/conforme/releases/download/v6.0.0/conforme-macos-x64"
      sha256 "5aae3c678ec93d93d476594ac365ae2daee73f5ad664711eb6866eaeea13b57d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/conforme/releases/download/v6.0.0/conforme-linux-arm64"
      sha256 "bad93e22dd388b4c49bac65cad39917572cfd01f58f4cbd182100472a09b4ff2"
    end

    on_intel do
      url "https://github.com/maxgfr/conforme/releases/download/v6.0.0/conforme-linux-x64"
      sha256 "2c70978a16642aa16a0c08fb05a0077af0102cdf45f95ea15e30adf6d60500cf"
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
