class Scopelet < Formula
  desc "Replace oversized agent command output with local, recoverable bounded views"
  homepage "https://github.com/maxgfr/scopelet"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/scopelet/releases/download/v1.3.1/scopelet-aarch64-apple-darwin"
      sha256 "31830adbec4be17433e66f7054f981f1a17cf4db1caa026c74d3159f464fa54a"
    end

    on_intel do
      url "https://github.com/maxgfr/scopelet/releases/download/v1.3.1/scopelet-x86_64-apple-darwin"
      sha256 "3c56934fce4be61bc3b32ecd5921dc37c45301aa3af75536fe19862714af7463"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/scopelet/releases/download/v1.3.1/scopelet-aarch64-unknown-linux-gnu"
      sha256 "b405f24a651eb5a40ad768bd91909e393d33e081b3e7bda9131799485b4c3986"
    end

    on_intel do
      url "https://github.com/maxgfr/scopelet/releases/download/v1.3.1/scopelet-x86_64-unknown-linux-gnu"
      sha256 "5e6e9f9c2fcdbe22d28982aef166e79fcd2c731cc7b9256329d14362828f6dc5"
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
