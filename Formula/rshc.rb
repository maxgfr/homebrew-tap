class Rshc < Formula
  desc "Encrypt shell scripts into compiled binaries (Rust reimplementation of SHC)"
  homepage "https://github.com/maxgfr/rshc"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/rshc/releases/download/v1.7.1/rshc-macos-arm64"
      sha256 "01e47e8714c3c91ac64b731b6a3e548ee124ccd1a9034f88821a72f4695726bc"
    end

    on_intel do
      url "https://github.com/maxgfr/rshc/releases/download/v1.7.1/rshc-macos-x64"
      sha256 "50edf18648e9d8e35cab835f88e012de4f9b70b81ef9205fe2959c697bbb8d26"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/maxgfr/rshc/releases/download/v1.7.1/rshc-linux-x64"
      sha256 "cca6fcb9b7b8b9848f158afa541450fadc5e5cf8a2b3a8b3fe8ee3495698b123"
    end
  end

  resource "rshc-runner" do
    on_macos do
      on_arm do
        url "https://github.com/maxgfr/rshc/releases/download/v1.7.1/rshc-runner-macos-arm64"
        sha256 "657547690c09095edd7b8da1bfbdcd5f0db8142efbeb3c0b6fca0da65442126b"
      end

      on_intel do
        url "https://github.com/maxgfr/rshc/releases/download/v1.7.1/rshc-runner-macos-x64"
        sha256 "80339877fb5c78fe7598b1b5bd8c199cb6f67fbaf00b627d469b29ec7e470e3b"
      end
    end

    on_linux do
      on_intel do
        url "https://github.com/maxgfr/rshc/releases/download/v1.7.1/rshc-runner-linux-x64"
        sha256 "5ad5338825b2c272976df15141fd5955ef626e2db85d7472c319fa808f6b3e70"
      end
    end
  end

  def install
    binary = Dir["rshc-*"].reject { |f| f.include?("runner") }.first

    if binary.nil?
      opoo "No rshc binary found"
      return
    end

    chmod 0755, binary
    bin.install binary => "rshc"

    resource("rshc-runner").stage do
      runner = Dir["rshc-runner-*"].first
      if runner
        chmod 0755, runner
        bin.install runner => "rshc-runner"
      end
    end
  end

  test do
    assert_match "rshc", shell_output("#{bin}/rshc --help 2>&1")
  end
end
