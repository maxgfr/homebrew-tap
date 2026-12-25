class Codexify < Formula
  desc "Manage Codex profiles, notifications, config backups and keep-awake sessions"
  homepage "https://github.com/maxgfr/codexify"
  license "MIT"

  depends_on "maxgfr/tap/conforme"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/codexify/releases/download/v0.5.3/codexify-macos-arm64"
      sha256 "a3ce8f7e76512e3ce97fc25bda5d70154c8f9b40d5cf32f7f23b0804c99aa0bc"
    end

    on_intel do
      url "https://github.com/maxgfr/codexify/releases/download/v0.5.3/codexify-macos-x64"
      sha256 "113cd5b0dd59550ec5540767be2e54adca2471a52492672a4dac81b768c83f44"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/codexify/releases/download/v0.5.3/codexify-linux-arm64"
      sha256 "382f34fb0f6b31ec25622eb02339cb50259819c3233399a5790430959f4729d4"
    end

    on_intel do
      url "https://github.com/maxgfr/codexify/releases/download/v0.5.3/codexify-linux-x64"
      sha256 "4a880c46cce42410bc31ac0d1e10d194a4747208bc48de3e04bf3d14e6395ef5"
    end
  end

  def install
    binary = Dir["codexify-*"].first

    if binary.nil?
      opoo "No codexify binary found"
      return
    end

    chmod 0755, binary
    bin.install binary => "codexify"
  end

  test do
    assert_match "codexify 0.5.3", shell_output("#{bin}/codexify --version")
  end
end
