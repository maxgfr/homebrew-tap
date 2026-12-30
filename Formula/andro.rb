class Andro < Formula
  desc "Run Android apps from the macOS terminal on a disposable native emulator"
  homepage "https://github.com/maxgfr/andro"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/andro/releases/download/v1.3.5/andro-macos-arm64"
      sha256 "7a528495aab9e24a5ba1e8dae40a567b36ba9ab74bf60543d18a5fac81085e2d"
    end

    on_intel do
      url "https://github.com/maxgfr/andro/releases/download/v1.3.5/andro-macos-x64"
      sha256 "a7b2a8362400672a44cbb4212ee7bcddce996dabda748e4903ff9201d30fb483"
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
