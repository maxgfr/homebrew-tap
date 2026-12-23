class Troupe < Formula
  desc "Drive a self-hosted Troupe studio for AI actor videos from the terminal"
  homepage "https://github.com/maxgfr/troupe"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/troupe/releases/download/v0.12.0/troupe-macos-arm64"
      sha256 "3d288ac81602537cdbbd5455485a80d2e905165f9ee45e670d051623ff46852a"
    end

    on_intel do
      url "https://github.com/maxgfr/troupe/releases/download/v0.12.0/troupe-macos-x64"
      sha256 "12afd96ed8efe57a9b44d70c71eb33db756805f3b4ee7ccf409ddf17cef73066"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/troupe/releases/download/v0.12.0/troupe-linux-arm64"
      sha256 "519a8ff49efaaa27261d2bfc4a7d1f667628a31854a7cfa364fb8d03246cd3db"
    end

    on_intel do
      url "https://github.com/maxgfr/troupe/releases/download/v0.12.0/troupe-linux-x64"
      sha256 "5569bce3c783469b339ce5d6510e231243e1a939967656619518b3be36e6ef7b"
    end
  end

  def install
    binary = Dir["troupe-*"].first
    odie "No troupe binary found" if binary.nil?

    chmod 0755, binary
    bin.install binary => "troupe"
  end

  def caveats
    <<~EOS
      The studio itself is not installed here: run it with Docker
      (https://github.com/maxgfr/troupe#quick-start), then
        troupe login --url http://localhost:3100
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/troupe --version").strip
    # No studio needed: the address of its Projects page.
    ENV["TROUPE_CONFIG_DIR"] = testpath/"config"
    assert_equal "http://127.0.0.1:9/dashboard",
                 shell_output("#{bin}/troupe open --print --url http://127.0.0.1:9").strip
  end
end
