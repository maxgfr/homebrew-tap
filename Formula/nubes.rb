class Nubes < Formula
  desc "Sync a folder with a GitHub repository you own"
  homepage "https://github.com/maxgfr/nubes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/nubes/releases/download/cli-v2.1.0/nubes-aarch64-apple-darwin"
      sha256 "1484680392f3a2f5d1c46056a70d85e3809befc52e978ead2c32810a2766bf9a"
    end

    on_intel do
      url "https://github.com/maxgfr/nubes/releases/download/cli-v2.1.0/nubes-x86_64-apple-darwin"
      sha256 "0f10f64ad2637ab58a83490153148bc7b18ef7a0da4e6a66ec64bceed21bd922"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/nubes/releases/download/cli-v2.1.0/nubes-aarch64-unknown-linux-gnu"
      sha256 "619d73bb3c4d6a629205a55e1c5e20f3e96b248312d5693c3fb8763e66ee7474"
    end

    on_intel do
      url "https://github.com/maxgfr/nubes/releases/download/cli-v2.1.0/nubes-x86_64-unknown-linux-gnu"
      sha256 "862c392ff74303c37c3c81a322265f8d6ef3053b7df5ce5305d0b6f42448a913"
    end
  end

  def install
    binary = Dir["nubes-*"].first

    if binary.nil?
      opoo "No nubes binary found"
      return
    end

    chmod 0755, binary
    bin.install binary => "nubes"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nubes --version")
    # Offline: the sync engine replays its shared test vectors.
    assert_match "selftest ok", shell_output("#{bin}/nubes selftest")
    assert_match "name: nubes", shell_output("#{bin}/nubes skill")
  end
end
