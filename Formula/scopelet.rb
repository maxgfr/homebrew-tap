class Scopelet < Formula
  desc "Replace oversized agent command output with local, recoverable bounded views"
  homepage "https://github.com/maxgfr/scopelet"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/scopelet/releases/download/v1.3.0/scopelet-aarch64-apple-darwin"
      sha256 "c07babdac45fefa15a628aecdb220f61def68b0f84665c6a0b7e84b42d607652"
    end

    on_intel do
      url "https://github.com/maxgfr/scopelet/releases/download/v1.3.0/scopelet-x86_64-apple-darwin"
      sha256 "d8d6a94733cd8eb3570e35768bfc26c0a854278a03259d5948ae02ab65e4a7ab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/scopelet/releases/download/v1.3.0/scopelet-aarch64-unknown-linux-gnu"
      sha256 "d0064a25979e5990f52b1ee27b4680a86808d32aaefd44ede7a6bda002097314"
    end

    on_intel do
      url "https://github.com/maxgfr/scopelet/releases/download/v1.3.0/scopelet-x86_64-unknown-linux-gnu"
      sha256 "798a03ef1c0f588c4df01d6f7b667cd1fb36aaa5d3aea724f34cac0cd00c22f7"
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
