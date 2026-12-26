class Secretgate < Formula
  desc "Redact secrets locally before they reach Claude Code, Codex or OpenCode"
  homepage "https://github.com/maxgfr/secretgate"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/secretgate/releases/download/v1.14.1/secretgate-macos-arm64"
      sha256 "f7dead10c61d0f657f2062c81d77a76d30d3c3439306e1eb98f461b31255cac5"
    end

    on_intel do
      url "https://github.com/maxgfr/secretgate/releases/download/v1.14.1/secretgate-macos-x64"
      sha256 "c0c9a4b1664ca13bc8d92f25b59be22b31a8f64141d7ee0667c036161c7a3529"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/secretgate/releases/download/v1.14.1/secretgate-linux-arm64"
      sha256 "533653cc8d789c86a705b711f9026ffba1286b43cb8bcb9281633dfc573bec4e"
    end

    on_intel do
      url "https://github.com/maxgfr/secretgate/releases/download/v1.14.1/secretgate-linux-x64"
      sha256 "915d6d5462129da23916bd21430547336b233791dcd5cfd320d6a5a01388b380"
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
