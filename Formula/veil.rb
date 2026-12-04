class Veil < Formula
  desc "Transfer files and chat peer-to-peer with end-to-end encryption in Veil rooms"
  homepage "https://github.com/maxgfr/veil"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/veil/releases/download/cli-v1.1.0/veil-aarch64-apple-darwin"
      sha256 "df9c2004740aab8b16283e0f749c90ab3f42ae7b52ba21197d3447dc680dd5c0"
    end

    on_intel do
      url "https://github.com/maxgfr/veil/releases/download/cli-v1.1.0/veil-x86_64-apple-darwin"
      sha256 "918cbdf09cb87f90cf14fef94f2dec8467216900a11741c587b1228df17f93ae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/veil/releases/download/cli-v1.1.0/veil-aarch64-unknown-linux-gnu"
      sha256 "c3d7fe81e900cce6a802dea02f42fb8eb52734296fdfbb56e1aaae8d99b9c594"
    end

    on_intel do
      url "https://github.com/maxgfr/veil/releases/download/cli-v1.1.0/veil-x86_64-unknown-linux-gnu"
      sha256 "c0415fbb3b97f3a959463cdcef97a2c2e0b36af03b2bd45548695b9ded380a7b"
    end
  end

  def install
    binary = Dir["veil-*"].first

    if binary.nil?
      opoo "No veil binary found"
      return
    end

    chmod 0755, binary
    bin.install binary => "veil"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/veil --version")
    # A fresh room link, generated offline: the same format the web app opens.
    assert_match %r{^https://maxgfr\.github\.io/veil/#[A-Za-z0-9_-]{43}$}, shell_output("#{bin}/veil new").strip
  end
end
