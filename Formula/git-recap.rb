class GitRecap < Formula
  desc "Commit recap generator: stats, bullet points and linked commit lists"
  homepage "https://github.com/maxgfr/git-recap"
  url "https://github.com/maxgfr/git-recap/archive/refs/tags/v2.6.0.tar.gz"
  sha256 "8f4cf98419d94dbe0f03a050e5bd97c86d914489b4d006ea1f9dde149bf6aa5e"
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
