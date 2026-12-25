class Nubes < Formula
  desc "Sync a folder with a GitHub repository you own"
  homepage "https://github.com/maxgfr/nubes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/nubes/releases/download/cli-v2.1.2/nubes-aarch64-apple-darwin"
      sha256 "71d3fb394c0c60b343c3361e7c23dff9b4aa868323b460535d18b8da3a893645"
    end

    on_intel do
      url "https://github.com/maxgfr/nubes/releases/download/cli-v2.1.2/nubes-x86_64-apple-darwin"
      sha256 "3cb95dbd39587511fc24ab8860650e1b2de86ee17db55c3f5bd955b9c120a92d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/nubes/releases/download/cli-v2.1.2/nubes-aarch64-unknown-linux-gnu"
      sha256 "79b082c4b746b7762e93abe9fa8e08ce6edc2d44f001aa619bbbd563a72e41c4"
    end

    on_intel do
      url "https://github.com/maxgfr/nubes/releases/download/cli-v2.1.2/nubes-x86_64-unknown-linux-gnu"
      sha256 "ae586081e6a820758fd24b32b037ef38c5e383f5ba03dea250e1ec87b4e8c277"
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
