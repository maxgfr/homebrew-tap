class Scopelet < Formula
  desc "Replace oversized agent command output with local, recoverable bounded views"
  homepage "https://github.com/maxgfr/scopelet"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/scopelet/releases/download/v1.3.3/scopelet-aarch64-apple-darwin"
      sha256 "4ddc6b462b366d9a21591c82a06a6b5f15cc84a3ade554120223eb685a5ff342"
    end

    on_intel do
      url "https://github.com/maxgfr/scopelet/releases/download/v1.3.3/scopelet-x86_64-apple-darwin"
      sha256 "38953ade966dc670d6eccebaf0eb9224ce853dc8ec3935951742db9a4503246e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/scopelet/releases/download/v1.3.3/scopelet-aarch64-unknown-linux-gnu"
      sha256 "ac9609e4033be6b1d74237f0eee51b8feaf8eaa95bb3e2bf8d013e6144781fb7"
    end

    on_intel do
      url "https://github.com/maxgfr/scopelet/releases/download/v1.3.3/scopelet-x86_64-unknown-linux-gnu"
      sha256 "6081f6ce993114ee30e196079e93fbc64ddfbaef5948c7f56b9ab63d65e20971"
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
