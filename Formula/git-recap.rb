class GitRecap < Formula
  desc "Commit recap generator: stats, bullet points and linked commit lists"
  homepage "https://github.com/maxgfr/git-recap"
  url "https://github.com/maxgfr/git-recap/archive/refs/tags/v2.6.6.tar.gz"
  sha256 "f2c86375b43a0b47d0ac3306a16929f413d0f484d69401bb7ef82f076defb847"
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
