class Andro < Formula
  desc "Run Android apps from the macOS terminal on a disposable native emulator"
  homepage "https://github.com/maxgfr/andro"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/andro/releases/download/v1.3.0/andro-macos-arm64"
      sha256 "c3d94f7280ba5363442bb1dea1a73256d871dd6e6fb2aa066fb973e272d1748f"
    end

    on_intel do
      url "https://github.com/maxgfr/andro/releases/download/v1.3.0/andro-macos-x64"
      sha256 "72cfc319aa9079860a160376273e306fdac90cab008d9da98e793721bd4be743"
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
