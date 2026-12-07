class Obscura < Formula
  desc "Decrypt, check and repair recordings from the obscura web studio"
  homepage "https://github.com/maxgfr/obscura"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/obscura/releases/download/cli-v2.0.4/obscura-aarch64-apple-darwin"
      sha256 "b48916b6cf6b7806d4bfc193e51b3471b4c3bbc0dc1682c313fc5d0f3a1a1f31"
    end

    on_intel do
      url "https://github.com/maxgfr/obscura/releases/download/cli-v2.0.4/obscura-x86_64-apple-darwin"
      sha256 "908dc9f71033af94bcc8197d2822b934bf0583f738e10ff8731c998fcee6a25a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/obscura/releases/download/cli-v2.0.4/obscura-aarch64-unknown-linux-gnu"
      sha256 "9bfd60f4eb34e32d4cb39dfd22110f6ccd1f76ac8f9517d9e133ae459bb085dd"
    end

    on_intel do
      url "https://github.com/maxgfr/obscura/releases/download/cli-v2.0.4/obscura-x86_64-unknown-linux-gnu"
      sha256 "b8a18731fdfbb9767863de92f6eccb0382f793c48423fa21229383d20aee2e2b"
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
