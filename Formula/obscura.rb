class Obscura < Formula
  desc "Decrypt, check and repair recordings from the obscura web studio"
  homepage "https://github.com/maxgfr/obscura"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/obscura/releases/download/cli-v2.0.1/obscura-aarch64-apple-darwin"
      sha256 "64dcd7451b0bea39c128c2ca1ed6261708ede413a02bcb62dc910d1e466d12b3"
    end

    on_intel do
      url "https://github.com/maxgfr/obscura/releases/download/cli-v2.0.1/obscura-x86_64-apple-darwin"
      sha256 "ba1e9d94d6e58b7036aa8bb74679496a1a7ea9156503bbb4272c6ceee46351e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/obscura/releases/download/cli-v2.0.1/obscura-aarch64-unknown-linux-gnu"
      sha256 "d86626c4d5393db0f99d43f74ed5f225b4701dbd2a95d853c27bab94660c91bc"
    end

    on_intel do
      url "https://github.com/maxgfr/obscura/releases/download/cli-v2.0.1/obscura-x86_64-unknown-linux-gnu"
      sha256 "7c784c545776477b58c8c0adaa877fd0bf2932217e1604841cf2eda92105bbdc"
    end
  end

  # homebrew-core ships an unrelated obscura (a headless browser) that also puts
  # `obscura` on PATH, so Homebrew must be told rather than left to fail at link
  # time with nothing the user can act on.
  conflicts_with "obscura", because: "both install an `obscura` binary"

  def install
    binary = Dir["obscura-*"].first

    if binary.nil?
      opoo "No obscura binary found"
      return
    end

    chmod 0755, binary
    bin.install binary => "obscura"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/obscura --version")
    # A studio link with the default layout, generated offline: the format the web app opens.
    assert_match %r{^https://maxgfr\.github\.io/obscura/#s=[A-Za-z0-9_-]+$}, shell_output("#{bin}/obscura new").strip
    # Seal and open round trip, wrong passphrase refused, link round trip.
    assert_match "ok: seal, wrong-passphrase, link", shell_output("#{bin}/obscura selftest")
  end
end
