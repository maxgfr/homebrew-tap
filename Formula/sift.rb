class Sift < Formula
  desc "Check whether an LLM fits and runs fast on your machine before downloading it"
  homepage "https://github.com/maxgfr/sift"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/sift/releases/download/v0.9.0/sift-macos-arm64"
      sha256 "b5a324a81c55a834055cff4931b4c74d4377d892b01de212b7e8034e35764831"
    end

    on_intel do
      url "https://github.com/maxgfr/sift/releases/download/v0.9.0/sift-macos-x64"
      sha256 "c7340ed9e77bdb226a84ed1fab17302585c7418a1fc1e384414642cdb3ef0654"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/sift/releases/download/v0.9.0/sift-linux-arm64"
      sha256 "d6fb28e26a0dc3d9fefa85946f9716b5906ad2d3275df2cad2f677166b42b0f1"
    end

    on_intel do
      url "https://github.com/maxgfr/sift/releases/download/v0.9.0/sift-linux-x64"
      sha256 "1de10e53d9a5b2c8cc30573a49ea97abe49eea9b3d13379599133e9549812b11"
    end
  end

  # homebrew/core ships an unrelated `sift`, a grep alternative. Both put a
  # `sift` on PATH, so Homebrew must be told rather than left to fail at link
  # time with nothing the user can act on.
  conflicts_with "sift", because: "both install a `sift` binary"

  def install
    binary = Dir["sift-*"].first

    if binary.nil?
      opoo "No sift binary found"
      return
    end

    chmod 0755, binary
    bin.install binary => "sift"
  end

  test do
    assert_match "sift", shell_output("#{bin}/sift --help 2>&1")
    # `engines` needs no network and no model, so it is a real end-to-end check
    # rather than a version string echo.
    assert_match "known engines", shell_output("#{bin}/sift engines 2>&1")
  end
end
