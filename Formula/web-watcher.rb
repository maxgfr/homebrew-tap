class WebWatcher < Formula
  desc "Watch APIs and websites for changes and get notified in the terminal"
  homepage "https://github.com/maxgfr/web-watcher"
  url "https://github.com/maxgfr/web-watcher/archive/refs/tags/v1.5.5.tar.gz"
  sha256 "6322a88fdac52e200e405d2a5b53591d10a2780cf3c7a0092ef2fbb72f0e0196"
  license "MIT"

  depends_on "curl"
  depends_on "jq"
  # Website mode hands HTML to `webindex extract` when it is installed.
  depends_on "maxgfr/tap/webindex"

  def install
    bin.install "script.sh" => "web-watcher"
  end

  test do
    system bin/"web-watcher", "--version"
    assert_match "--ignore", shell_output("#{bin}/web-watcher --help")
  end
end
