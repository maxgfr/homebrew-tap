class Secretgate < Formula
  desc "Redact secrets locally before they reach Claude Code, Codex or OpenCode"
  homepage "https://github.com/maxgfr/secretgate"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/secretgate/releases/download/v1.14.0/secretgate-macos-arm64"
      sha256 "db97f3628af9cfa103949fbf5a1811fad3e9e21d04f1914bca720adfac62b7c7"
    end

    on_intel do
      url "https://github.com/maxgfr/secretgate/releases/download/v1.14.0/secretgate-macos-x64"
      sha256 "83a7f4c40675202af61cfcb5a93915fe0171c970b2aa261dad666b113f20b031"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/secretgate/releases/download/v1.14.0/secretgate-linux-arm64"
      sha256 "ed91e834fdd3b4966af00c64dd9c825df489845fbaa84325c945ab481c637df1"
    end

    on_intel do
      url "https://github.com/maxgfr/secretgate/releases/download/v1.14.0/secretgate-linux-x64"
      sha256 "04ce3e1596f1ccf7c228054fa9794290417d44661f47eddc21b3683e8bb88557"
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
