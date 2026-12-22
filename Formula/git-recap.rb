class GitRecap < Formula
  desc "Commit recap generator: stats, bullet points and linked commit lists"
  homepage "https://github.com/maxgfr/git-recap"
  url "https://github.com/maxgfr/git-recap/archive/refs/tags/v2.6.2.tar.gz"
  sha256 "93d19633f6560cfeb8d3c516d982fc44de216d91f575d2ef571786f837643600"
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
