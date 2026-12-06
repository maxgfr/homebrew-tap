class Nubes < Formula
  desc "Sync a folder with a GitHub repository you own"
  homepage "https://github.com/maxgfr/nubes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/nubes/releases/download/cli-v2.0.4/nubes-aarch64-apple-darwin"
      sha256 "133da87d1082e76b7d638841f2ef87a32e1cd38703ecff5258e01392e1719545"
    end

    on_intel do
      url "https://github.com/maxgfr/nubes/releases/download/cli-v2.0.4/nubes-x86_64-apple-darwin"
      sha256 "7cb488baa54e5d31c52b550a693b5f4cfe100d76aa23ff495fdb67e0201ed5ba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/nubes/releases/download/cli-v2.0.4/nubes-aarch64-unknown-linux-gnu"
      sha256 "2040f8a95045dc4d71b25dfbdc4bc2513e72ad0f399381738fab02f34e5e36ac"
    end

    on_intel do
      url "https://github.com/maxgfr/nubes/releases/download/cli-v2.0.4/nubes-x86_64-unknown-linux-gnu"
      sha256 "1e9859dee1a28dde35613064716935d7a7d5e4cd27ffeb067d5ea68902128a9c"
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
