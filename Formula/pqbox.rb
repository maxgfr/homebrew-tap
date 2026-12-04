class Pqbox < Formula
  desc "Seal, sign and verify files with hybrid post-quantum cryptography"
  homepage "https://github.com/maxgfr/pqbox"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.2.0/pqbox-aarch64-apple-darwin"
      sha256 "c98725b3fbcab7eeaadafbcbd7f969d85ffc00fed2c3050d17fdfd6367b25941"
    end

    on_intel do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.2.0/pqbox-x86_64-apple-darwin"
      sha256 "07ae51f0148e69e8489a30f6c00c4dc03d55b3b4bf89ad44cd03a4d86b16af9d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.2.0/pqbox-aarch64-unknown-linux-gnu"
      sha256 "0f22110110d47ba0aec4383bb47fc2e8c90ae6a0a9aa391f73f36597f099032a"
    end

    on_intel do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.2.0/pqbox-x86_64-unknown-linux-gnu"
      sha256 "62e2ae047191a2b40ba4a3d6d98b78540b81179eea2bf4844526b9104886718b"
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
