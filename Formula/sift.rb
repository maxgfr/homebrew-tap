class Sift < Formula
  desc "Check whether an LLM fits and runs fast on your machine before downloading it"
  homepage "https://github.com/maxgfr/sift"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/sift/releases/download/v0.10.1/sift-macos-arm64"
      sha256 "42e4d2b3fb1e464d5d4b926e116b2fd4069c38a43032b395c048c24b8196f86b"
    end

    on_intel do
      url "https://github.com/maxgfr/sift/releases/download/v0.10.1/sift-macos-x64"
      sha256 "7e9fb2b953baa3e61e67512a272a152a0518a91963f8645bfb87c3f8de64f62e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/sift/releases/download/v0.10.1/sift-linux-arm64"
      sha256 "f14ff7b37203d6c2ab57b7bf4770bfe381b1695bd729b0e24595e908d2712698"
    end

    on_intel do
      url "https://github.com/maxgfr/sift/releases/download/v0.10.1/sift-linux-x64"
      sha256 "4d8429952cbddd6ecdc29a977ff222e00412085b1f584721729b1b2b94b7213c"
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
