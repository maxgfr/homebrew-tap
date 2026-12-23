class Pqbox < Formula
  desc "Seal, sign and verify files with hybrid post-quantum cryptography"
  homepage "https://github.com/maxgfr/pqbox"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.4.2/pqbox-aarch64-apple-darwin"
      sha256 "ea60b30848133bcfead0993d91eabfe15a4bc170ed5d79c86a708c900231ba0f"
    end

    on_intel do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.4.2/pqbox-x86_64-apple-darwin"
      sha256 "4059b47b0e19ee4468080fdb46911f294cc02202cc8569a3a4f112dadf55b8c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.4.2/pqbox-aarch64-unknown-linux-gnu"
      sha256 "681d77990d6922677992e1a058e9256507d77fe18d9f60734e88b12f239d281b"
    end

    on_intel do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.4.2/pqbox-x86_64-unknown-linux-gnu"
      sha256 "1e7c10b8f2f23eb76b019b692be5e9955344da9aea86554b9f73f04fc3841073"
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
