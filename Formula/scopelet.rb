class Scopelet < Formula
  desc "Replace oversized agent command output with local, recoverable bounded views"
  homepage "https://github.com/maxgfr/scopelet"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/scopelet/releases/download/v1.3.4/scopelet-aarch64-apple-darwin"
      sha256 "160fd9edb24c0659ea5ecfc8cd958f19c5f6564a894d6e04a2c766c61715c029"
    end

    on_intel do
      url "https://github.com/maxgfr/scopelet/releases/download/v1.3.4/scopelet-x86_64-apple-darwin"
      sha256 "b34d619fa6641de0b44ba8e4d518f2d16e7f53dbc9c9e2b804877e333740803e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/scopelet/releases/download/v1.3.4/scopelet-aarch64-unknown-linux-gnu"
      sha256 "b8a950535413613a0bcd45df94380bf2baeb5a4ba264e348b6c91d1987a8e62e"
    end

    on_intel do
      url "https://github.com/maxgfr/scopelet/releases/download/v1.3.4/scopelet-x86_64-unknown-linux-gnu"
      sha256 "ef11d3b956498ae43eeb469d1366b2954905140194a2ea81bfd9bf77baa189e1"
    end
  end

  def install
    binary = Dir["scopelet-*"].first

    if binary.nil?
      opoo "No scopelet binary found"
      return
    end

    chmod 0755, binary
    bin.install binary => "scopelet"
  end

  def caveats
    <<~EOS
      The binary compresses nothing on its own. Install the agent hooks with:

        scopelet install --agent all

      That copies this binary to ~/.config/scopelet/bin/scopelet and points the
      Claude Code, Codex and OpenCode hooks at the copy, so re-run it after every
      brew upgrade scopelet. Check the result with: scopelet doctor

      The model-invocable skill is a separate install:
        npx skills add maxgfr/scopelet --skill scopelet --global -a codex claude-code opencode -y
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/scopelet --version")
    # Under the threshold nothing is substituted, so the bytes must come back
    # exactly. A real end-to-end run of the compressor, with no network, no model
    # call and its own cache, rather than a version string echo.
    assert_equal "hello world\n",
                 pipe_output("#{bin}/scopelet compress --cache-dir #{testpath}/cache", "hello world\n")
  end
end
