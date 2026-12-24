class Andro < Formula
  desc "Run Android apps from the macOS terminal on a disposable native emulator"
  homepage "https://github.com/maxgfr/andro"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/andro/releases/download/v1.3.3/andro-macos-arm64"
      sha256 "eb4b74a061565f1524089f548bb1a49660bec892d73582ed4f8eb23673469751"
    end

    on_intel do
      url "https://github.com/maxgfr/andro/releases/download/v1.3.3/andro-macos-x64"
      sha256 "c0c48966f725d2b3e73003131b77e3742389d2427aecb677bbd40886a783a9b7"
    end
  end

  def install
    binary = Dir["andro-*"].first

    if binary.nil?
      opoo "No andro binary found"
      return
    end

    chmod 0755, binary
    bin.install binary => "andro"
  end

  test do
    assert_match "andro", shell_output("#{bin}/andro --help 2>&1")
  end
end
