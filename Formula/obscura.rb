class Obscura < Formula
  desc "Decrypt, check and repair recordings from the obscura web studio"
  homepage "https://github.com/maxgfr/obscura"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/obscura/releases/download/cli-v2.0.0/obscura-aarch64-apple-darwin"
      sha256 "432727ec58892f999ae72045fac4a3b2ebc1e3d0eadcb97799bd9bd0faf7ab49"
    end

    on_intel do
      url "https://github.com/maxgfr/obscura/releases/download/cli-v2.0.0/obscura-x86_64-apple-darwin"
      sha256 "c002d8f5bb57c20e8ed760c63f37981b3b485b9c237a5e03f53867dc8b149a44"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/obscura/releases/download/cli-v2.0.0/obscura-aarch64-unknown-linux-gnu"
      sha256 "9ef3155d65cefb92aef3fcf665b93dc64c1b9a3f7a32b5e13496df62b0efb3aa"
    end

    on_intel do
      url "https://github.com/maxgfr/obscura/releases/download/cli-v2.0.0/obscura-x86_64-unknown-linux-gnu"
      sha256 "40bef3e70f6b096edd84fa04f61650c182c1ef4a7df426ad62804450cdc9a867"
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
