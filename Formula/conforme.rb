class Conforme < Formula
  desc "Sync AI coding agent configuration from any tool to all others"
  homepage "https://github.com/maxgfr/conforme"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/conforme/releases/download/v6.0.9/conforme-macos-arm64"
      sha256 "a97947f4474f38a5df08690299e707bbf3a96e1627f61fab0dbacff8bc6f0e8c"
    end

    on_intel do
      url "https://github.com/maxgfr/conforme/releases/download/v6.0.9/conforme-macos-x64"
      sha256 "857d694001eb2aee17c93292a97f4ac55163e25925baf1e9f4242609c1b56265"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/conforme/releases/download/v6.0.9/conforme-linux-arm64"
      sha256 "2263e4296e636978acf4703a104da6a1dbe8ab5f7d0b5b74d182b9dc9c5ed91d"
    end

    on_intel do
      url "https://github.com/maxgfr/conforme/releases/download/v6.0.9/conforme-linux-x64"
      sha256 "87bff8bf3a1dbc0e1e3800f64e1a1fe1e4c7a51476e9d0471a372343c1112825"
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
