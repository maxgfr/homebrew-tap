class Obscura < Formula
  desc "Decrypt, check and repair recordings from the obscura web studio"
  homepage "https://github.com/maxgfr/obscura"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/obscura/releases/download/cli-v2.2.1/obscura-aarch64-apple-darwin"
      sha256 "6925ec4e9bda8c17347708a0a6592daca6ec4059a49f94192ea30cb7373ee450"
    end

    on_intel do
      url "https://github.com/maxgfr/obscura/releases/download/cli-v2.2.1/obscura-x86_64-apple-darwin"
      sha256 "dc1e2e5531209bd1b4fd879a7d9f473319e1dcb9cea0b3240c4f9ac3bbfa1b4a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/obscura/releases/download/cli-v2.2.1/obscura-aarch64-unknown-linux-gnu"
      sha256 "55d9cbc59f8ea59238132f69c7d1823c0bb91c6e38b42c16b1c40991ab182ac8"
    end

    on_intel do
      url "https://github.com/maxgfr/obscura/releases/download/cli-v2.2.1/obscura-x86_64-unknown-linux-gnu"
      sha256 "b9650c3a4876cf7f1cf58aaa2e8a382f5e0dd5b1b7c57858b82078b85100ca9c"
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
