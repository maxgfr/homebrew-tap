class Conforme < Formula
  desc "Sync AI coding agent configuration from any tool to all others"
  homepage "https://github.com/maxgfr/conforme"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/conforme/releases/download/v6.0.1/conforme-macos-arm64"
      sha256 "bd6ac8f6b71b433890c78184b6fbdfc995dead72f008a38190a06118c74f9818"
    end

    on_intel do
      url "https://github.com/maxgfr/conforme/releases/download/v6.0.1/conforme-macos-x64"
      sha256 "b617a901197454219cbb1dc3502b28a309d03166434e7a0237387e191d86e3d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/conforme/releases/download/v6.0.1/conforme-linux-arm64"
      sha256 "e8adc6c609f50ef513cf96db20007a97fdb1dc60f26afd5fa2290f53ef86ce4a"
    end

    on_intel do
      url "https://github.com/maxgfr/conforme/releases/download/v6.0.1/conforme-linux-x64"
      sha256 "045109aa43848c6c0f5c88a592dedc361ea8984c8d0a4e5e7a850d5941a27646"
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
