class Secretgate < Formula
  desc "Redact secrets locally before they reach Claude Code, Codex or OpenCode"
  homepage "https://github.com/maxgfr/secretgate"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/secretgate/releases/download/v1.14.2/secretgate-macos-arm64"
      sha256 "cd07b22576bf7753db0da4c7b721d4fadb31302b2c36e977def6baa63a611cd8"
    end

    on_intel do
      url "https://github.com/maxgfr/secretgate/releases/download/v1.14.2/secretgate-macos-x64"
      sha256 "7c2cf17a308d286563bb430964d345e5b1279a115c8c39510f78024a3e566e08"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/secretgate/releases/download/v1.14.2/secretgate-linux-arm64"
      sha256 "4d566cdc3a1e5978e57d1c1b9911bf140495309bb8b01f7a80679de8754da69b"
    end

    on_intel do
      url "https://github.com/maxgfr/secretgate/releases/download/v1.14.2/secretgate-linux-x64"
      sha256 "e9dbd6364f57b4b9655cac57ad0b033e88cfeacec810ecbaa5317e1d52826dc3"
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
