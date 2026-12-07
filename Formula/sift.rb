class Sift < Formula
  desc "Check whether an LLM fits and runs fast on your machine before downloading it"
  homepage "https://github.com/maxgfr/sift"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/sift/releases/download/v0.8.0/sift-macos-arm64"
      sha256 "f056ebb6ddd2abb8627e3fc2e012513d84cac47240bc78ccc68307a65902a882"
    end

    on_intel do
      url "https://github.com/maxgfr/sift/releases/download/v0.8.0/sift-macos-x64"
      sha256 "4c0c9ba963f22621b746eaa0cfb14e3b6f13b50537289aacb9c6c04cf3d4f7f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/sift/releases/download/v0.8.0/sift-linux-arm64"
      sha256 "e3404d37b58b6170ed00e4dbcd349dcae38956f2efd718b83ee086d9c7cb09d9"
    end

    on_intel do
      url "https://github.com/maxgfr/sift/releases/download/v0.8.0/sift-linux-x64"
      sha256 "6df1b11d7101310063e04aee69a04661c78a2afed2810e34d76ee0155ea1dd7d"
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
