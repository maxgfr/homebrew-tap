class Secretgate < Formula
  desc "Redact secrets locally before they reach Claude Code, Codex or OpenCode"
  homepage "https://github.com/maxgfr/secretgate"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/secretgate/releases/download/v1.10.1/secretgate-macos-arm64"
      sha256 "f52e4a85c885bc0b054288dac010383a8606bccc94c36a2b82a211ccfaed6b10"
    end

    on_intel do
      url "https://github.com/maxgfr/secretgate/releases/download/v1.10.1/secretgate-macos-x64"
      sha256 "770e946d8478def475dcb94b6422ce02397609fb333960d71a0fb196aa1268d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/secretgate/releases/download/v1.10.1/secretgate-linux-arm64"
      sha256 "b47ba0919d213d6ea4189b6fea1f6a12e2473c020233982f0ac6136e38383781"
    end

    on_intel do
      url "https://github.com/maxgfr/secretgate/releases/download/v1.10.1/secretgate-linux-x64"
      sha256 "74051b32473c1bdd2705192cb787206ab581b39233dbcf8ab721502ed50a62c7"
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
