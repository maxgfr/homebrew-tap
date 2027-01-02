class InstaWhoUnfollowedMe < Formula
  desc "List the Instagram accounts that do not follow you back"
  homepage "https://github.com/maxgfr/insta-who-unfollowed-me"
  url "https://registry.npmjs.org/insta-who-unfollowed-me/-/insta-who-unfollowed-me-1.8.0.tgz"
  sha256 "b30791691eb657baa827cfb9faad36d19da1039a0f7016a3ffdc0c893439c447"
  license "MIT"

  depends_on "node"
  # Password logins run instagrapi in a virtualenv that the CLI creates with the
  # python3 on its PATH.
  depends_on "python@3.15"

  def install
    system "npm", "install", *std_npm_args
    env = { PATH: "#{formula_opt_bin("node")}:#{formula_opt_bin("python@3.15")}:$PATH" }
    (bin/"insta-who-unfollowed-me").write_env_script libexec/"bin/insta-who-unfollowed-me", env
  end

  def caveats
    <<~EOS
      The first password login installs instagrapi into
        ~/.insta-who-unfollowed-me/python
      Installed with npm before? Remove that copy, it has the same command name:
        npm uninstall -g --prefix #{HOMEBREW_PREFIX} insta-who-unfollowed-me
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/insta-who-unfollowed-me --version").strip
    # Offline: a malformed session cookie is refused before any request.
    output = shell_output("#{bin}/insta-who-unfollowed-me --sessionid bad 2>&1", 1)
    assert_match "does not look like an Instagram sessionid cookie", output
  end
end
