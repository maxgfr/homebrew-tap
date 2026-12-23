class Codexfeine < Formula
  desc "Keep your machine awake for the duration of an OpenAI Codex session"
  homepage "https://github.com/maxgfr/claudfeine"
  url "https://github.com/maxgfr/claudfeine/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "bfc0686e2454401338a519c6b642e99e4a0d5357bf7701a144daceb60425b568"
  license "MIT"

  def install
    bin.install "claudfeine" => "codexfeine"
    doc.install "README.md", "LICENSE", "CHANGELOG.md", "CONTRIBUTING.md"
  end

  test do
    assert_match "codexfeine", shell_output("#{bin}/codexfeine --feine-version")
  end
end
