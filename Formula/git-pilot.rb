class GitPilot < Formula
  desc "Automate git with AI-written commits, conflict resolution and auto-rebase"
  homepage "https://github.com/maxgfr/git-pilot"
  url "https://github.com/maxgfr/git-pilot/archive/refs/tags/v2.3.1.tar.gz"
  sha256 "204e601fe574311834a154ea15ca04f1c997af786b4f3a8f0ed174ab8ddb88b7"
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
