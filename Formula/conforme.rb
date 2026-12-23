class Conforme < Formula
  desc "Sync AI coding agent configuration from any tool to all others"
  homepage "https://github.com/maxgfr/conforme"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/conforme/releases/download/v6.0.6/conforme-macos-arm64"
      sha256 "926cc57ca3ec6a662224f28e9223e736f828cf205dc07f8a4e40440282335d65"
    end

    on_intel do
      url "https://github.com/maxgfr/conforme/releases/download/v6.0.6/conforme-macos-x64"
      sha256 "e26952d72f8e071d2133f455c8a2f66d28f8a17cbbfd5074c948bc72ff52518b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/conforme/releases/download/v6.0.6/conforme-linux-arm64"
      sha256 "a657c314a3df3893475df402a187c38ee2a2ac4c96833e6136d267166eea28c0"
    end

    on_intel do
      url "https://github.com/maxgfr/conforme/releases/download/v6.0.6/conforme-linux-x64"
      sha256 "729e880d40c513bc7d4a4d0ffe06e2a629b4c42bc79a311d9cc0775d061c8c5f"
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
