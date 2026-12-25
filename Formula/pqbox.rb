class Pqbox < Formula
  desc "Seal, sign and verify files with hybrid post-quantum cryptography"
  homepage "https://github.com/maxgfr/pqbox"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.4.4/pqbox-aarch64-apple-darwin"
      sha256 "9424fd8bb5b0cd76e3bcb4afd35918cd7c52c987db881075f6a04178bfa65c36"
    end

    on_intel do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.4.4/pqbox-x86_64-apple-darwin"
      sha256 "a0306e39f988cfb09ddbb5e938c56052061674562d7b970e892a19292a87c59b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.4.4/pqbox-aarch64-unknown-linux-gnu"
      sha256 "911935ce262c0dfff6b612c564ec96ed2ddfc2f2bdb9e3fd7a6add801ba38c76"
    end

    on_intel do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.4.4/pqbox-x86_64-unknown-linux-gnu"
      sha256 "879453c5e58543e55c08f7cda66dc1554e11c8812d91de52067c2e2c186bfd7f"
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
