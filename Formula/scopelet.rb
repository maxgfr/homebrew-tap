class Scopelet < Formula
  desc "Replace oversized agent command output with local, recoverable bounded views"
  homepage "https://github.com/maxgfr/scopelet"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/scopelet/releases/download/v1.2.14/scopelet-aarch64-apple-darwin"
      sha256 "00b70f04615f36940a1f254fe58733b6a8bfca2113ced5daba3f66d8741ce4dc"
    end

    on_intel do
      url "https://github.com/maxgfr/scopelet/releases/download/v1.2.14/scopelet-x86_64-apple-darwin"
      sha256 "993940256cfb2d7f8ed054726ada48ac90fff0b202379feab23e6d816d34d83a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/scopelet/releases/download/v1.2.14/scopelet-aarch64-unknown-linux-gnu"
      sha256 "bb005c6e84ad1da8632754cb80907be6ddb3ec5ad83e59d1e82580d12b47b27f"
    end

    on_intel do
      url "https://github.com/maxgfr/scopelet/releases/download/v1.2.14/scopelet-x86_64-unknown-linux-gnu"
      sha256 "62e41f50191feeaa52c309e9c706ce8fdec57f23c4a21d64d672bb2c0d302c00"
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
