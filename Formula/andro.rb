class Andro < Formula
  desc "Run Android apps from the macOS terminal on a disposable native emulator"
  homepage "https://github.com/maxgfr/andro"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/andro/releases/download/v1.3.1/andro-macos-arm64"
      sha256 "30fc2c74f15fbc4484f802f198c28337a82d98beda52a323522980c1c94930f7"
    end

    on_intel do
      url "https://github.com/maxgfr/andro/releases/download/v1.3.1/andro-macos-x64"
      sha256 "0182edc5f8aba761905e64c68af7a0c8088b82cd5977d0aff8c5c687af812c8d"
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
