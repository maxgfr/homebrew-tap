class Obscura < Formula
  desc "Decrypt, check and repair recordings from the obscura web studio"
  homepage "https://github.com/maxgfr/obscura"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/obscura/releases/download/cli-v2.2.0/obscura-aarch64-apple-darwin"
      sha256 "1a5b1c8f19f0c845471fddb7fbd80921a5976ef702258bf34c050bc585f32d71"
    end

    on_intel do
      url "https://github.com/maxgfr/obscura/releases/download/cli-v2.2.0/obscura-x86_64-apple-darwin"
      sha256 "335dc9fd81bc042313cb8f7d97507858143364f14ad49c6089c0f199551b9bc3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/obscura/releases/download/cli-v2.2.0/obscura-aarch64-unknown-linux-gnu"
      sha256 "ce6ce6acacc1b9650eb983d9a3676ee3341d25871e19a6b455e939ad86218c0e"
    end

    on_intel do
      url "https://github.com/maxgfr/obscura/releases/download/cli-v2.2.0/obscura-x86_64-unknown-linux-gnu"
      sha256 "3fc8b1f7882eed20526f429614eade9082eb829db75a027e54ed03360ab94e92"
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
