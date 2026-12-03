class Pqbox < Formula
  desc "Seal, sign and verify files with hybrid post-quantum cryptography"
  homepage "https://github.com/maxgfr/pqbox"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.0.0/pqbox-aarch64-apple-darwin"
      sha256 "bb52dc4d495711b9419e2e9e10a54de93bd6af938563ac03c454b56e38566d63"
    end

    on_intel do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.0.0/pqbox-x86_64-apple-darwin"
      sha256 "5b2f486feb3a2d816baf0dbc19d4abf9d7dab0c58e70f6732bd0c75d98c25dd1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.0.0/pqbox-aarch64-unknown-linux-gnu"
      sha256 "506b4246c6e9f88afdb104757b63c97111b97c1a626dcb1e2677a88126d19055"
    end

    on_intel do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.0.0/pqbox-x86_64-unknown-linux-gnu"
      sha256 "2fbce245b82260f49f20fc23120ac9044ec8c94f93831997ee8fab3186b0d1da"
    end
  end

  def install
    binary = Dir["pqbox-*"].first

    if binary.nil?
      opoo "No pqbox binary found"
      return
    end

    chmod 0755, binary
    bin.install binary => "pqbox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pqbox --version")
    # Offline self-check: seal/open and sign/verify round trips, tamper refusal, known answers.
    assert_match(/selftest: all \d+ checks passed/, shell_output("#{bin}/pqbox selftest"))
  end
end
