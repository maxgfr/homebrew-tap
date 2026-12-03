class Pqbox < Formula
  desc "Seal, sign and verify files with hybrid post-quantum cryptography"
  homepage "https://github.com/maxgfr/pqbox"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.1.0/pqbox-aarch64-apple-darwin"
      sha256 "3904c3226e86bb1518490c270191af66c52655ff82c79fc71dc5fafd321f6432"
    end

    on_intel do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.1.0/pqbox-x86_64-apple-darwin"
      sha256 "718a87a9e1861e1d133e892cfcd8cff2480a0f708c89d99e1d2b2843311ea1f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.1.0/pqbox-aarch64-unknown-linux-gnu"
      sha256 "eef87d0c3935e3e168ba8d5e1ad9565601f048ac0033b5fc1816eda37351ba4b"
    end

    on_intel do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.1.0/pqbox-x86_64-unknown-linux-gnu"
      sha256 "c189e53dfe6845311da2f7bb4a68e679a099ee3f8b6fdc208c77f75ca66d9d0a"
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
