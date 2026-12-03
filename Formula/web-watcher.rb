class WebWatcher < Formula
  desc "Watch APIs and websites for changes and get notified in the terminal"
  homepage "https://github.com/maxgfr/web-watcher"
  url "https://github.com/maxgfr/web-watcher/archive/refs/tags/v1.5.1.tar.gz"
  sha256 "4809157f9817d5ddc3d4b6fa37c86efc2a113d8ce3d03e366e194731bf56ef06"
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
