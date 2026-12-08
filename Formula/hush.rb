class Hush < Formula
  desc "Chat and transfer files with post-quantum end-to-end encryption"
  homepage "https://github.com/maxgfr/hush"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.2.1/hush-aarch64-apple-darwin"
      sha256 "4fd2cfd3150414721e727a22166ae50bf0e6bd7e27ca531b6a7942806660b001"
    end

    on_intel do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.2.1/hush-x86_64-apple-darwin"
      sha256 "ebead03a94819f5019a832cbbd08d4f785725dbbce4400fad72de8b9f56a25f9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.2.1/hush-aarch64-unknown-linux-gnu"
      sha256 "c7585162e2a47673cefa642e241cf508b64e5a72db15c037d418f00fa5ff5b18"
    end

    on_intel do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.2.1/hush-x86_64-unknown-linux-gnu"
      sha256 "29323d4117a78a1ce17b9088f46ef40e9ac9972a1e9bf14b88af862e14b139bf"
    end
  end

  def install
    binary = Dir["hush-*"].first

    if binary.nil?
      opoo "No hush binary found"
      return
    end

    chmod 0755, binary
    bin.install binary => "hush"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hush --version")
    # A fresh link, generated offline: the same format the web app opens.
    link = shell_output("#{bin}/hush new").strip
    assert_match %r{^https://maxgfr\.github\.io/hush/#[1-9]\.s\.[A-Za-z0-9_-]{43}\.[0-9a-z]+$}, link
  end
end
