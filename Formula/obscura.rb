class Obscura < Formula
  desc "Decrypt, check and repair recordings from the obscura web studio"
  homepage "https://github.com/maxgfr/obscura"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/obscura/releases/download/cli-v2.1.0/obscura-aarch64-apple-darwin"
      sha256 "9df1c90a27d22579866332935c76611e8a36e91e45a0ec6515ae8c087fa9dc12"
    end

    on_intel do
      url "https://github.com/maxgfr/obscura/releases/download/cli-v2.1.0/obscura-x86_64-apple-darwin"
      sha256 "6830dc3654e1514a6572b1323a9ca14f1d338ed00dd12537bd315f6055cb3ce4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/obscura/releases/download/cli-v2.1.0/obscura-aarch64-unknown-linux-gnu"
      sha256 "3ce521aa5925f0785e2d0149981cad0455afa553cdd28c630ff20f750b893d50"
    end

    on_intel do
      url "https://github.com/maxgfr/obscura/releases/download/cli-v2.1.0/obscura-x86_64-unknown-linux-gnu"
      sha256 "3c4be16c5e7473c0c0dbfe170910b2daf6b53eb1e407045b16569cf83978821a"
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
