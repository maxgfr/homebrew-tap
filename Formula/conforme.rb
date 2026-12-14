class Conforme < Formula
  desc "Sync AI coding agent configuration from any tool to all others"
  homepage "https://github.com/maxgfr/conforme"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/conforme/releases/download/v6.0.2/conforme-macos-arm64"
      sha256 "f0097bac4f3f2133615e91086b8735f0cc689426b4c2919af8472192ddda01f8"
    end

    on_intel do
      url "https://github.com/maxgfr/conforme/releases/download/v6.0.2/conforme-macos-x64"
      sha256 "2f96a1c4d490b664a317fc1112197b642c80f976092353496dd08ea925b46e65"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/conforme/releases/download/v6.0.2/conforme-linux-arm64"
      sha256 "739027b6ec6f270500e9d42b264168632a51e51b4b0bc2a9ffac56676a0a0b35"
    end

    on_intel do
      url "https://github.com/maxgfr/conforme/releases/download/v6.0.2/conforme-linux-x64"
      sha256 "8df210c3bd1417c1fed94fd2dc618058c02aa7685b53110dc508352fc100f39b"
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
