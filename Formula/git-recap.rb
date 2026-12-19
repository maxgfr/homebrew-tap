class GitRecap < Formula
  desc "Commit recap generator: stats, bullet points and linked commit lists"
  homepage "https://github.com/maxgfr/git-recap"
  url "https://github.com/maxgfr/git-recap/archive/refs/tags/v2.6.1.tar.gz"
  sha256 "d7476da65cb3f8571f9ab05f788b1d3cf70ae48786150fc531e7ff519d9972cc"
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
