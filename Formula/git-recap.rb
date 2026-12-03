class GitRecap < Formula
  desc "Commit recap generator: stats, bullet points and linked commit lists"
  homepage "https://github.com/maxgfr/git-recap"
  url "https://github.com/maxgfr/git-recap/archive/refs/tags/v2.3.0.tar.gz"
  sha256 "e52df8b41b0317350241b39e329ef20ca79712f115a27441b4c77621a414cb3e"
  license "MIT"

  depends_on "gh"
  depends_on "git"
  depends_on "jq"

  def install
    bin.install "script.sh" => "git-recap"
  end

  test do
    system bin/"git-recap", "--version"
  end
end
