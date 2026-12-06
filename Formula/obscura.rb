class Obscura < Formula
  desc "Decrypt, check and repair recordings from the obscura web studio"
  homepage "https://github.com/maxgfr/obscura"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/obscura/releases/download/cli-v2.0.2/obscura-aarch64-apple-darwin"
      sha256 "5e0ec4da921c653e05c3a2a883a5c513adda66b8ab172bcc0287e5581c8c3504"
    end

    on_intel do
      url "https://github.com/maxgfr/obscura/releases/download/cli-v2.0.2/obscura-x86_64-apple-darwin"
      sha256 "8534e2fe0059936566d6df657320758337cb0dd29836bab361db779185ba403a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/obscura/releases/download/cli-v2.0.2/obscura-aarch64-unknown-linux-gnu"
      sha256 "595950e4703774edbe6b019138220b8d7ab1b930716edeec07b55b98ee25bc55"
    end

    on_intel do
      url "https://github.com/maxgfr/obscura/releases/download/cli-v2.0.2/obscura-x86_64-unknown-linux-gnu"
      sha256 "666a5584b085cb83abe7cc347682791aa92abd38f2f3639ee871d09f3f32c894"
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
