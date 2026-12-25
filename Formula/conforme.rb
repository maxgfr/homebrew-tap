class Conforme < Formula
  desc "Sync AI coding agent configuration from any tool to all others"
  homepage "https://github.com/maxgfr/conforme"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/conforme/releases/download/v6.0.7/conforme-macos-arm64"
      sha256 "cc9167e19824aefa9e85a784b02da374ae9ccbb779bac80ed42bcfb423d81eb3"
    end

    on_intel do
      url "https://github.com/maxgfr/conforme/releases/download/v6.0.7/conforme-macos-x64"
      sha256 "118b70306c047aafa605ec1aa9235a5359ce620e425928b0c4fd0df1ddcc362e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/conforme/releases/download/v6.0.7/conforme-linux-arm64"
      sha256 "e58e0b3341b7b4c93ecefeb04013de680febb6ceabcaf81c9bde5d5408c927ea"
    end

    on_intel do
      url "https://github.com/maxgfr/conforme/releases/download/v6.0.7/conforme-linux-x64"
      sha256 "fd037ea9b4f747d8676d9a5b3b6b7e51360357973c5d18390dc1f8cf50a18efb"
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
