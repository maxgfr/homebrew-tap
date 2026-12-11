class Harn < Formula
  desc "Run a shell-first coding agent with API models, ChatGPT or the Claude CLI"
  homepage "https://maxgfr.github.io/harn/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/harn/releases/download/v2.5.0/harn-macos-arm64"
      sha256 "7810ff51adeec463b26650826231db1ddd3a5f57ca4ba4819fed9c91f1a8d8c6"
    end

    on_intel do
      url "https://github.com/maxgfr/harn/releases/download/v2.5.0/harn-macos-x64"
      sha256 "6381f68b0977bf47c62a69b577bc2fa5982e648226879e0b1c3037d5426456d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/harn/releases/download/v2.5.0/harn-linux-arm64"
      sha256 "47bbe2c050e12d64f4049d993f745bc932892c5b985e65634f6813110ae51c09"
    end

    on_intel do
      url "https://github.com/maxgfr/harn/releases/download/v2.5.0/harn-linux-x64"
      sha256 "40e8ca01448737d247868edb6ea87932072edea073cb4c36f7d568e0c819dbff"
    end
  end

  def install
    binary = Dir["harn-*"].first

    odie "No harn binary found" if binary.nil?

    chmod 0755, binary
    bin.install binary => "harn"
  end

  test do
    assert_match "harn #{version}", shell_output("#{bin}/harn --version")
  end
end
