class Secretgate < Formula
  desc "Redact secrets locally before they reach Claude Code, Codex or OpenCode"
  homepage "https://github.com/maxgfr/secretgate"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/secretgate/releases/download/v1.11.0/secretgate-macos-arm64"
      sha256 "61935328f1fe51f9bfb01e6969dd675eeb4285998f0342467a2a11c01d626bad"
    end

    on_intel do
      url "https://github.com/maxgfr/secretgate/releases/download/v1.11.0/secretgate-macos-x64"
      sha256 "0e6a0f276e3f4546e8b2ba8b6e6b7935920893ac30d463b2d300f5a45f92800e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/secretgate/releases/download/v1.11.0/secretgate-linux-arm64"
      sha256 "a4ca92e5423cd9d19225af1a9d1f9e5c27be9a1252da1422c855f635a0731977"
    end

    on_intel do
      url "https://github.com/maxgfr/secretgate/releases/download/v1.11.0/secretgate-linux-x64"
      sha256 "1733f0f876b5bcef05c1b189bb8f809b3321b1f955d52a3e9b3c44d793b6f64e"
    end
  end

  def install
    binary = Dir["secretgate-*"].first

    if binary.nil?
      opoo "No secretgate binary found"
      return
    end

    chmod 0755, binary
    bin.install binary => "secretgate"
  end

  def caveats
    <<~EOS
      Run `secretgate init` to protect Claude Code / Codex / OpenCode.
      The hooks run a copy pinned under ~/.secretgate/bin, so re-run
      `secretgate init` after each `brew upgrade`.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/secretgate --version")
    # A real offline scan: a fake AWS key id, built by concatenation so no
    # literal credential sits in this file. Findings exit 1.
    fake = "AKIA" + "Q7R2M3XBL4WPZ6TK"
    output = pipe_output("#{bin}/secretgate scan - --no-gitleaks", "aws key #{fake} ok\n", 1)
    assert_match "aws-access-token", output
  end
end
