class Secretgate < Formula
  desc "Redact secrets locally before they reach Claude Code, Codex or OpenCode"
  homepage "https://github.com/maxgfr/secretgate"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/secretgate/releases/download/v1.12.0/secretgate-macos-arm64"
      sha256 "c18b3d5d17a26b8e06266a088986e2c2fb9947973ff25032342c52627d3cd233"
    end

    on_intel do
      url "https://github.com/maxgfr/secretgate/releases/download/v1.12.0/secretgate-macos-x64"
      sha256 "dccc01d6d7c300bc4d5098ace8a2fdc7c3d78b9b93178a79022fb852d0ac9c10"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/secretgate/releases/download/v1.12.0/secretgate-linux-arm64"
      sha256 "b7e1dfa3217910d8148d21934ff50cfd674ad54f94ef23433ae0d267413bb7bf"
    end

    on_intel do
      url "https://github.com/maxgfr/secretgate/releases/download/v1.12.0/secretgate-linux-x64"
      sha256 "cdcc695118f95b1c6386dee16e253da8bbe37e829cec684e52156cc971893f04"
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
