class Nubes < Formula
  desc "Sync a folder with a GitHub repository you own"
  homepage "https://github.com/maxgfr/nubes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/nubes/releases/download/cli-v2.0.3/nubes-aarch64-apple-darwin"
      sha256 "a707ba8de0f0596ffbe1399aff4d05eec63880c03427f5820f66fdc731e1a2c2"
    end

    on_intel do
      url "https://github.com/maxgfr/nubes/releases/download/cli-v2.0.3/nubes-x86_64-apple-darwin"
      sha256 "211cda27f25ac0495f11921182303e73cb4bbe6e0ba9c43e251e90a0d5b462bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/nubes/releases/download/cli-v2.0.3/nubes-aarch64-unknown-linux-gnu"
      sha256 "6ad04ff01d97c6b34c6cb2049e42c54864b1739fc6d301f338c3767f4c982d3f"
    end

    on_intel do
      url "https://github.com/maxgfr/nubes/releases/download/cli-v2.0.3/nubes-x86_64-unknown-linux-gnu"
      sha256 "eba5e9b7d57f52385f3fbb3cc7781d404acc78e3f656ff9adeb2b304e190d5e8"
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
