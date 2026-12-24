class Pqbox < Formula
  desc "Seal, sign and verify files with hybrid post-quantum cryptography"
  homepage "https://github.com/maxgfr/pqbox"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.4.3/pqbox-aarch64-apple-darwin"
      sha256 "1ba66891827f0d7d3b0bcab817fe0a9c23eab92f600eebc34ea0710e14d89b8d"
    end

    on_intel do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.4.3/pqbox-x86_64-apple-darwin"
      sha256 "9392f0be94bac122e7883283b37f908008b05492b3673ddced4520ff2e0756f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.4.3/pqbox-aarch64-unknown-linux-gnu"
      sha256 "ffdfb62db21432afd2617066eb1fb1d0bbd4b4d4dbedefbcbbd221555dd962e3"
    end

    on_intel do
      url "https://github.com/maxgfr/pqbox/releases/download/v1.4.3/pqbox-x86_64-unknown-linux-gnu"
      sha256 "9bbb4cd20d97a2ad45447b627e958e0ed2ad9f0bd51ce8598de1ffab5463dd56"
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
