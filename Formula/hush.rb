class Hush < Formula
  desc "Chat and transfer files with post-quantum end-to-end encryption"
  homepage "https://github.com/maxgfr/hush"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.2.0/hush-aarch64-apple-darwin"
      sha256 "928ff8c77934dce1093c50fc5e3e3c92c66d4387d4fa82969bfb705421a18bcb"
    end

    on_intel do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.2.0/hush-x86_64-apple-darwin"
      sha256 "93361df23837d57f1726b6ed71743125014a624b4ac2c9179b4030dceab66d78"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.2.0/hush-aarch64-unknown-linux-gnu"
      sha256 "9e9eb4b4c99357c7fc5a3ac2bb9d2b479cae574b55ecd506d9da3cbf63388e55"
    end

    on_intel do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.2.0/hush-x86_64-unknown-linux-gnu"
      sha256 "24d19121196e6eea16acb7a958dfd574562ddfdb941f636e27bbaacef026222c"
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
