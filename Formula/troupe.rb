class Troupe < Formula
  desc "Drive a self-hosted Troupe studio for AI actor videos from the terminal"
  homepage "https://github.com/maxgfr/troupe"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/troupe/releases/download/v0.9.4/troupe-macos-arm64"
      sha256 "12695f50f97af886793031f8d793b0002d26e9bfebba6fed5f6a327105b9890b"
    end

    on_intel do
      url "https://github.com/maxgfr/troupe/releases/download/v0.9.4/troupe-macos-x64"
      sha256 "65881e3e1bd77f014e1c552c1066198afeba13f6bf74f6ce428866ba48bead26"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/troupe/releases/download/v0.9.4/troupe-linux-arm64"
      sha256 "901f91cb297076a87e9d0326597d72234ea1853e5309e80120caf2b0aefba63c"
    end

    on_intel do
      url "https://github.com/maxgfr/troupe/releases/download/v0.9.4/troupe-linux-x64"
      sha256 "4eb9d961e8bed7b128e7e21eb26cda16f049ad639ade6e15626ccf45387081ba"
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
