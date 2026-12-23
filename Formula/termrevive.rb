class Termrevive < Formula
  desc "Save and restore terminal sessions and their running programs across reboots"
  homepage "https://github.com/maxgfr/termrevive"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/termrevive/releases/download/v1.8.0/termrevive-aarch64-apple-darwin"
      sha256 "0a32161a9fd7b65a90f97b2289cf156ab520b263e134ae8fa8dab8c6358b24f5"
    end

    on_intel do
      url "https://github.com/maxgfr/termrevive/releases/download/v1.8.0/termrevive-x86_64-apple-darwin"
      sha256 "3d81c93c9e538807cdadc1d08ecb71fc50c0baefe59f73b3e41588f8dcdee563"
    end
  end

  def install
    binary = Dir["termrevive-*"].first

    if binary.nil?
      opoo "No termrevive binary found"
      return
    end

    chmod 0755, binary
    bin.install binary => "termrevive"
  end

  def caveats
    <<~EOS
      termrevive restores Ghostty, iTerm2, kitty and Terminal.app windows, and
      resumes Claude Code, Codex, Mistral Vibe, opencode and Kilo sessions. Run
        termrevive doctor --fix
      once: terminals then stop reopening their own windows on top of a restore,
      and kitty gets the remote control termrevive drives it with (restart kitty).
      Agent skill: npx skills add maxgfr/termrevive
      Using its LaunchAgents? Re-run `termrevive install` after each upgrade.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/termrevive --version")
    # Offline: an empty state directory has no snapshot, and no terminal is touched.
    ENV["XDG_STATE_HOME"] = testpath/"state"
    assert_equal "no snapshot yet", shell_output("#{bin}/termrevive list").strip
    assert_match "name: termrevive", shell_output("#{bin}/termrevive skill")
  end
end
