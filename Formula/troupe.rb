class Troupe < Formula
  desc "Drive a self-hosted Troupe studio for AI actor videos from the terminal"
  homepage "https://github.com/maxgfr/troupe"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/troupe/releases/download/v0.12.3/troupe-macos-arm64"
      sha256 "c108b431e6a477445aa408352a0e2b130db564a852c346ddb76c1bdbb31c9304"
    end

    on_intel do
      url "https://github.com/maxgfr/troupe/releases/download/v0.12.3/troupe-macos-x64"
      sha256 "1de91f56e278ffdaca9da1143546ed3872b267dea21825327488163ad7d89f0d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/troupe/releases/download/v0.12.3/troupe-linux-arm64"
      sha256 "7dc5f21f63acc4a65ad1e09f840fba7fb4701101035f699ece19cbe0011d28db"
    end

    on_intel do
      url "https://github.com/maxgfr/troupe/releases/download/v0.12.3/troupe-linux-x64"
      sha256 "c9581b98afc39dd84cc67c07c1d144508fad422601f1568612384b4e893a78b9"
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
