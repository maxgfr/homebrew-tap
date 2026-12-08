class Pqbox < Formula
  desc "Seal, sign and verify files with hybrid post-quantum cryptography"
  homepage "https://github.com/maxgfr/pqbox"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.4.1/pqbox-aarch64-apple-darwin"
      sha256 "1f90d2664abe3c99267e4d9aa6162e83321c05ed6103611fed85e7d029ddcefb"
    end

    on_intel do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.4.1/pqbox-x86_64-apple-darwin"
      sha256 "68c8d94ee8469b63fc010a09bbd84022913d1c71ed61cfba341bb232cf140a67"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.4.1/pqbox-aarch64-unknown-linux-gnu"
      sha256 "d735ae197c7d8d6bb3603846a3013ac750c397b95b7145f9629e5f5b5637d31f"
    end

    on_intel do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.4.1/pqbox-x86_64-unknown-linux-gnu"
      sha256 "e845e5c6a4779fd2fe8f976d840b3f185d5626740661f93e5ab43d19f06e2dc5"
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
