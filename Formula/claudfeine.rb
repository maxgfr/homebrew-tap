class Claudfeine < Formula
  desc "Keep your machine awake for the duration of a Claude Code session"
  homepage "https://github.com/maxgfr/claudfeine"
  url "https://github.com/maxgfr/claudfeine/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "bfc0686e2454401338a519c6b642e99e4a0d5357bf7701a144daceb60425b568"
  license "MIT"

  def install
    bin.install "claudfeine"
    doc.install "README.md", "LICENSE", "CHANGELOG.md", "CONTRIBUTING.md"
  end

  test do
    assert_match "claudfeine", shell_output("#{bin}/claudfeine --feine-version")
  end
end
