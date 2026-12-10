class Harn < Formula
  desc "Run a shell-first coding agent with API models, ChatGPT or the Claude CLI"
  homepage "https://maxgfr.github.io/harn/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/harn/releases/download/v2.1.0/harn-macos-arm64"
      sha256 "aba3b6bae8ed29f709da823170db50451890eb24c1f104a80b68db0d65c255ed"
    end

    on_intel do
      url "https://github.com/maxgfr/harn/releases/download/v2.1.0/harn-macos-x64"
      sha256 "ab3ec1477f618bbc066e3228d9e4f11cdeb0771425ff8b3c8646f714a3023fdf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/harn/releases/download/v2.1.0/harn-linux-arm64"
      sha256 "66094949409419aed92d035f0f31ab140064e964645f4f96bea3ad907730f341"
    end

    on_intel do
      url "https://github.com/maxgfr/harn/releases/download/v2.1.0/harn-linux-x64"
      sha256 "3ad1bf7d3569bf24bba9457205cc4c2222326b2c09bf73637d70284af1aae3ea"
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
