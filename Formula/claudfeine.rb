class Claudfeine < Formula
  desc "Keep your machine awake for the duration of a Claude Code session"
  homepage "https://github.com/maxgfr/claudfeine"
  url "https://github.com/maxgfr/claudfeine/archive/refs/tags/v1.1.2.tar.gz"
  sha256 "93622b32c55d26fe459433184b981334733bb705865d326bad769dfc41206ed1"
  license "MIT"

  def install
    bin.install "claudfeine"
    doc.install "README.md", "LICENSE", "CHANGELOG.md", "CONTRIBUTING.md"
  end

  test do
    assert_match "claudfeine", shell_output("#{bin}/claudfeine --feine-version")
  end
end
