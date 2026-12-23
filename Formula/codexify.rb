class Codexify < Formula
  desc "Manage Codex profiles, notifications, config backups and keep-awake sessions"
  homepage "https://github.com/maxgfr/codexify"
  license "MIT"

  depends_on "maxgfr/tap/conforme"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/codexify/releases/download/v0.5.2/codexify-macos-arm64"
      sha256 "1d57b11059bdfeb2f30093ce0b708606dac47fe4e3526b077039d143071d3df6"
    end

    on_intel do
      url "https://github.com/maxgfr/codexify/releases/download/v0.5.2/codexify-macos-x64"
      sha256 "2f912ac918cfadc6b6a7d1f8771597811aee63b89a9f2c2a1b70906973c280f0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/codexify/releases/download/v0.5.2/codexify-linux-arm64"
      sha256 "3ca82fc51a520d89b64632694dc145548de97fb03c45c1aa714905bb0618769e"
    end

    on_intel do
      url "https://github.com/maxgfr/codexify/releases/download/v0.5.2/codexify-linux-x64"
      sha256 "cdde6261c8ecf22aa26c2c0e2b1597ffa3121c7933260b69c1cac5d351404d7f"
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
    assert_match "codexify 0.5.2", shell_output("#{bin}/codexify --version")
  end
end
