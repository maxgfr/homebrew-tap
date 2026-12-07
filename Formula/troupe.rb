class Troupe < Formula
  desc "Drive a self-hosted Troupe studio for AI actor videos from the terminal"
  homepage "https://github.com/maxgfr/troupe"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/troupe/releases/download/v0.9.2/troupe-macos-arm64"
      sha256 "e558818e9024ee8c682de9d8d3c4c90121378567612b28859acd2cbf5caa053c"
    end

    on_intel do
      url "https://github.com/maxgfr/troupe/releases/download/v0.9.2/troupe-macos-x64"
      sha256 "3df52db35efd9193666132a64ae726f209d12668b729eea3997bc5a048678203"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/troupe/releases/download/v0.9.2/troupe-linux-arm64"
      sha256 "84d6a47b3176e0f8cce2058cd08db82e77e22e5001affce43b49e0c0dbdb62d3"
    end

    on_intel do
      url "https://github.com/maxgfr/troupe/releases/download/v0.9.2/troupe-linux-x64"
      sha256 "d886fb258b68a9a9fe4be2ded8637067d51b1a03db74c11946f45563be6b3f0e"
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
