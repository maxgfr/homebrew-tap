class Nubes < Formula
  desc "Sync a folder with a GitHub repository you own"
  homepage "https://github.com/maxgfr/nubes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/nubes/releases/download/cli-v2.0.6/nubes-aarch64-apple-darwin"
      sha256 "ae9899659f6ce812d366e10d12d547102b115382ff8a79ffb84a44bee4cdf393"
    end

    on_intel do
      url "https://github.com/maxgfr/nubes/releases/download/cli-v2.0.6/nubes-x86_64-apple-darwin"
      sha256 "6ebb1aa1a78ca9c5ece6b16815c9e6cf347c9d90cf7e06aee7e90780e4d9c457"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/nubes/releases/download/cli-v2.0.6/nubes-aarch64-unknown-linux-gnu"
      sha256 "5837b9a1baaaf193de1b3256b2808137ec4410927710461f52e7151bb4f11756"
    end

    on_intel do
      url "https://github.com/maxgfr/nubes/releases/download/cli-v2.0.6/nubes-x86_64-unknown-linux-gnu"
      sha256 "0f9fc2b7932fb5e877578782c6a525a8aeffac173f15885026036252bbca97aa"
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
