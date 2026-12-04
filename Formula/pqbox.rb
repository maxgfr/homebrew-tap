class Pqbox < Formula
  desc "Seal, sign and verify files with hybrid post-quantum cryptography"
  homepage "https://github.com/maxgfr/pqbox"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.2.1/pqbox-aarch64-apple-darwin"
      sha256 "7814d047ceb90cdb287e69d4b7599f4ee0d1c29e696390b20b29f477deffafa8"
    end

    on_intel do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.2.1/pqbox-x86_64-apple-darwin"
      sha256 "8a7a0b3baa8d723cffe7adfbdcdc55a1beb3f03abfded955717e85e76e1673d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.2.1/pqbox-aarch64-unknown-linux-gnu"
      sha256 "9fee1b7e4b4e56b784780bf02f4049ca044417596a540ea3eb74cf945355b204"
    end

    on_intel do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.2.1/pqbox-x86_64-unknown-linux-gnu"
      sha256 "4b012b6ce6d9108cf0d5639dfb815dc941bfab2f9117e9c965f1def066c5e766"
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
