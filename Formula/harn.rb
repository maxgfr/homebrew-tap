class Harn < Formula
  desc "Run a shell-first coding agent with API models, ChatGPT or the Claude CLI"
  homepage "https://maxgfr.github.io/harn/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/harn/releases/download/v1.2.0/harn-macos-arm64"
      sha256 "7b2f12d0af8510bfdc0ab69c420426ff5740c7788b3d1526a531331a93a3177a"
    end

    on_intel do
      url "https://github.com/maxgfr/harn/releases/download/v1.2.0/harn-macos-x64"
      sha256 "363e80b03e3a8b2340fff33b8402691f6e21ee4b903abef085ef3f350f62f7a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/harn/releases/download/v1.2.0/harn-linux-arm64"
      sha256 "35e9c17ffb87725bad3d4229037034df82de9ae7055e8a243b182443cb48f51c"
    end

    on_intel do
      url "https://github.com/maxgfr/harn/releases/download/v1.2.0/harn-linux-x64"
      sha256 "0dc0c2860f40bb7b6e1a3a3a2c9babb6082606786566aeaf1e93fed708d3ed93"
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
