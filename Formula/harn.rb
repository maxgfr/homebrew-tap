class Harn < Formula
  desc "Run a shell-first coding agent with API models, ChatGPT or the Claude CLI"
  homepage "https://maxgfr.github.io/harn/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/harn/releases/download/v2.5.2/harn-macos-arm64"
      sha256 "3a9e5b6857968771e9b54e5e1a7063452789a6e51ef62421e8dc6119fbc3f518"
    end

    on_intel do
      url "https://github.com/maxgfr/harn/releases/download/v2.5.2/harn-macos-x64"
      sha256 "dda89828796f7ebf71a7ad72b08aa22d0a6d9d7db8471900e5686d62600893a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/harn/releases/download/v2.5.2/harn-linux-arm64"
      sha256 "0f0815f7393baf634ca6880d1718c31c14d26a8788d84e1353fe911a55fc04d0"
    end

    on_intel do
      url "https://github.com/maxgfr/harn/releases/download/v2.5.2/harn-linux-x64"
      sha256 "f07650516a65c3e00f806b3fe7f23c27b1fb53957d6831757c10728db015cd8a"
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
