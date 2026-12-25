class GitPilot < Formula
  desc "Automate git with AI-written commits, conflict resolution and auto-rebase"
  homepage "https://github.com/maxgfr/git-pilot"
  url "https://github.com/maxgfr/git-pilot/archive/refs/tags/v2.3.3.tar.gz"
  sha256 "c2ecee6562848f98963f929393cc4e58a0e9cc93f4001ebd2734529e0376291b"
  license "MIT"

  depends_on "curl"
  depends_on "jq"

  def install
    bin.install "script.sh" => "git-pilot"
  end

  test do
    system bin/"git-pilot", "--version"
  end
end
