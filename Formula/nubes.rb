class Nubes < Formula
  desc "Sync a folder with a GitHub repository you own"
  homepage "https://github.com/maxgfr/nubes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/nubes/releases/download/cli-v2.0.5/nubes-aarch64-apple-darwin"
      sha256 "139bb90b4c2e38071220501b1bb4649fac54c6c153b692cf071243704f1eb33a"
    end

    on_intel do
      url "https://github.com/maxgfr/nubes/releases/download/cli-v2.0.5/nubes-x86_64-apple-darwin"
      sha256 "e140bf1682312655e7afe6a75645231a0884421cfdf8b81b66ee15549df18851"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/nubes/releases/download/cli-v2.0.5/nubes-aarch64-unknown-linux-gnu"
      sha256 "8e93553d676d366fd3dcbbbbe834a2b2b5514ae315a4bb078533f86020347a9c"
    end

    on_intel do
      url "https://github.com/maxgfr/nubes/releases/download/cli-v2.0.5/nubes-x86_64-unknown-linux-gnu"
      sha256 "9b3b4087ff3571246928a46b02fa0282c62469f7e7c6d2835d94ed371bd2aa65"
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
