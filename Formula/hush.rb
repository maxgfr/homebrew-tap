class Hush < Formula
  desc "Chat and transfer files with post-quantum end-to-end encryption"
  homepage "https://github.com/maxgfr/hush"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.1.2/hush-aarch64-apple-darwin"
      sha256 "a963f0fdfecea7c0de70c0de8c00405165fbef0f963ce801bcdc807ac1c31974"
    end

    on_intel do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.1.2/hush-x86_64-apple-darwin"
      sha256 "184f05c87d39365898eeefd5d678edb3b27c5cf209038da9693acffc6c37b5fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.1.2/hush-aarch64-unknown-linux-gnu"
      sha256 "03db141e4371ecc9cdc805c6ab062b58cb3459416a3f251e3793730f416a27a6"
    end

    on_intel do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.1.2/hush-x86_64-unknown-linux-gnu"
      sha256 "e77db6ebfb7273c020e60c7270b0fdc7e9e187d8b120cba442d4f469873f918b"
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
