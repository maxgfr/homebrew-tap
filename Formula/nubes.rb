class Nubes < Formula
  desc "Sync a folder with a GitHub repository you own"
  homepage "https://github.com/maxgfr/nubes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/nubes/releases/download/cli-v2.0.2/nubes-aarch64-apple-darwin"
      sha256 "dd599f975c6b61c9f2a03a7d54a43b5107a06a5f36ae18c0fc2f2902c8fbf7fd"
    end

    on_intel do
      url "https://github.com/maxgfr/nubes/releases/download/cli-v2.0.2/nubes-x86_64-apple-darwin"
      sha256 "3f0aaccfa1cc1008cfde368a084a395ced204860d1f143e70043d190a1cc129f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/nubes/releases/download/cli-v2.0.2/nubes-aarch64-unknown-linux-gnu"
      sha256 "1e8788c80365e8a783be79fcb7d5c0f20ae3470d814bb30a5aebb569c8581b3f"
    end

    on_intel do
      url "https://github.com/maxgfr/nubes/releases/download/cli-v2.0.2/nubes-x86_64-unknown-linux-gnu"
      sha256 "50ca2c820715f2cf9b897998628dd0bc706d5097b9e3fc316229a39b14add7db"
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
