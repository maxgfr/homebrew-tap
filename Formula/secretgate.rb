class Secretgate < Formula
  desc "Redact secrets locally before they reach Claude Code, Codex or OpenCode"
  homepage "https://github.com/maxgfr/secretgate"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/secretgate/releases/download/v1.12.1/secretgate-macos-arm64"
      sha256 "6cc1450d2f5375cae077a21c0c2069351e1024b474b106c081230c8c4a3173b3"
    end

    on_intel do
      url "https://github.com/maxgfr/secretgate/releases/download/v1.12.1/secretgate-macos-x64"
      sha256 "02ad3e19b23b41f466841914eba3a2185abee10236254f7858efb8fe895fd683"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/secretgate/releases/download/v1.12.1/secretgate-linux-arm64"
      sha256 "858b6a8348e0a78ffc19c88f0534fcbef97dbbf0f1c091ae11fa7a4389eca625"
    end

    on_intel do
      url "https://github.com/maxgfr/secretgate/releases/download/v1.12.1/secretgate-linux-x64"
      sha256 "d8bcdf06e74d7736391a154e42108c972503e5cb774fe6c83d9b7eae08328af0"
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
