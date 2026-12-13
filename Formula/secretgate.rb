class Secretgate < Formula
  desc "Redact secrets locally before they reach Claude Code, Codex or OpenCode"
  homepage "https://github.com/maxgfr/secretgate"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/secretgate/releases/download/v1.13.1/secretgate-macos-arm64"
      sha256 "cd40227293627b74980ccb1ceab0fd655c78b6e696b44b7eb779f28ebd29e820"
    end

    on_intel do
      url "https://github.com/maxgfr/secretgate/releases/download/v1.13.1/secretgate-macos-x64"
      sha256 "5af6de1de06a42d5526d473945ad842297da21d620af0b4308d6a9ec68101730"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/secretgate/releases/download/v1.13.1/secretgate-linux-arm64"
      sha256 "90b89a1f8b90ab298aad65377d94e240736ec9418559bd6435cebb05f40e27cd"
    end

    on_intel do
      url "https://github.com/maxgfr/secretgate/releases/download/v1.13.1/secretgate-linux-x64"
      sha256 "d831fa8425f94b2df486d61efab5d1efe840bd252e3d7629cf69d4c0adb86a81"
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
