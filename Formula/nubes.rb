class Nubes < Formula
  desc "Sync a folder with a GitHub repository you own"
  homepage "https://github.com/maxgfr/nubes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/nubes/releases/download/cli-v2.1.1/nubes-aarch64-apple-darwin"
      sha256 "0566ed3f6036b6cc52b6b87a856375b5374e522c4375d0f0e7a70284b35e7cca"
    end

    on_intel do
      url "https://github.com/maxgfr/nubes/releases/download/cli-v2.1.1/nubes-x86_64-apple-darwin"
      sha256 "71569a7b22fd1d715c2765c8624619bbde5920492529d2472c4eadb3a48cd94e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/nubes/releases/download/cli-v2.1.1/nubes-aarch64-unknown-linux-gnu"
      sha256 "ff620fe42d8b87465eccabf0ff3eaaf01a8dcde51789319210fc91db12ba0053"
    end

    on_intel do
      url "https://github.com/maxgfr/nubes/releases/download/cli-v2.1.1/nubes-x86_64-unknown-linux-gnu"
      sha256 "a2e194a104ac15287d3b40705374e005df57fa0b7b47346adec0e4c7ec8a647a"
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
