class Pqbox < Formula
  desc "Seal, sign and verify files with hybrid post-quantum cryptography"
  homepage "https://github.com/maxgfr/pqbox"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.4.0/pqbox-aarch64-apple-darwin"
      sha256 "637099df1a7e81624638a1c97175aaf5d2a630d78a76e468e7f9c61032bfd230"
    end

    on_intel do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.4.0/pqbox-x86_64-apple-darwin"
      sha256 "9612adf5c3ec5c5f0b10e14aa15d3e02f318607cafd6029aa318b4aeb3a1c21c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.4.0/pqbox-aarch64-unknown-linux-gnu"
      sha256 "0d6d452f2b4807236855c7e5f3525befb0123a79bc3e0eb3ce6030d341349a64"
    end

    on_intel do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.4.0/pqbox-x86_64-unknown-linux-gnu"
      sha256 "afe060df883b66a821ffd1bcb5deb1d6b608e99aae5e7fa81c45129644ce8ff3"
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
