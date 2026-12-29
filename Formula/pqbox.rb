class Pqbox < Formula
  desc "Seal, sign and verify files with hybrid post-quantum cryptography"
  homepage "https://github.com/maxgfr/pqbox"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.4.5/pqbox-aarch64-apple-darwin"
      sha256 "d69163c562de5675d78b37218573d237cd802ed61e35dba8981472b944fbdba0"
    end

    on_intel do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.4.5/pqbox-x86_64-apple-darwin"
      sha256 "e7f351e18181320dd89de2cc0b799a2b62043d76a7090d3c769b4832a649fd6f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.4.5/pqbox-aarch64-unknown-linux-gnu"
      sha256 "6ae142fca02118e7117bb8f27b34fe5ab20a0f40a4739a1bcac8ee244dcd07b2"
    end

    on_intel do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.4.5/pqbox-x86_64-unknown-linux-gnu"
      sha256 "aadf8993e6f1ff0257c9ef5f8ec7eae55081bad2af489baebdb31d445ac9604f"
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
