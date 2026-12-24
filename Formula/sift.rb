class Sift < Formula
  desc "Check whether an LLM fits and runs fast on your machine before downloading it"
  homepage "https://github.com/maxgfr/sift"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/sift/releases/download/v0.10.0/sift-macos-arm64"
      sha256 "ad1ab6a289f76f34e03c374a458249f2f3b12248e6a361bdd265c0494fc02305"
    end

    on_intel do
      url "https://github.com/maxgfr/sift/releases/download/v0.10.0/sift-macos-x64"
      sha256 "ed2b13ed6fbd2b8163d64de303c7d336b81f901785097e8caf3557ead668c274"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/sift/releases/download/v0.10.0/sift-linux-arm64"
      sha256 "c117ad02fba6c2e582ea587d76b0feb10b2b0f49b86d70dea5bd6c626f61b04c"
    end

    on_intel do
      url "https://github.com/maxgfr/sift/releases/download/v0.10.0/sift-linux-x64"
      sha256 "c1df28a7e7ee748697fc63bd69ebc8db77daeaaeb41f9357fc6f2148e87c7e10"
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
