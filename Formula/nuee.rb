class Nuee < Formula
  desc "Share compute, files and hosting over a private short-lived cloud from one link"
  homepage "https://github.com/maxgfr/nuee"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/nuee/releases/download/v0.11.0/nuee-aarch64-apple-darwin"
      sha256 "50ad3abbdef519a214c7682dba39e86a6bc6ae14fadbc12a9c72898683d53317"
    end

    on_intel do
      url "https://github.com/maxgfr/nuee/releases/download/v0.11.0/nuee-x86_64-apple-darwin"
      sha256 "35c4c73fb8956a06940da843e12baad9e69aef33cb9fc53b48537ce0f1c7d812"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/nuee/releases/download/v0.11.0/nuee-aarch64-unknown-linux-gnu"
      sha256 "e85148e582b530df9918b214669f27bc41743e20ee9b1556505fafc502402230"
    end

    on_intel do
      url "https://github.com/maxgfr/nuee/releases/download/v0.11.0/nuee-x86_64-unknown-linux-gnu"
      sha256 "065d97199b7d08b588c0c57075dbe978aa62cdcde8a87bb89f0614d3b4dfe985"
    end
  end

  def install
    binary = Dir["nuee-*"].first

    if binary.nil?
      opoo "No nuee binary found"
      return
    end

    chmod 0755, binary
    bin.install binary => "nuee"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nuee --version")
    # Offline self-check: wasm golden outputs, links, signatures, encryption, an in-memory swarm.
    assert_match "selftest ok", shell_output("#{bin}/nuee selftest")
    # The identity key is created once in the config dir and read back on the next run.
    config = testpath/"config"
    first = shell_output("#{bin}/nuee --config-dir #{config} id").lines.first.strip
    assert_match(/\A\h{64}\z/, first)
    assert_equal first, shell_output("#{bin}/nuee --config-dir #{config} id").lines.first.strip
    assert_path_exists config/"secret.key"
  end
end
