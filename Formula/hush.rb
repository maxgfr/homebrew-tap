class Hush < Formula
  desc "Chat and transfer files with post-quantum end-to-end encryption"
  homepage "https://github.com/maxgfr/hush"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.5.1/hush-aarch64-apple-darwin"
      sha256 "40050eac22b19e0cb4d75d3c5a591ffb2ae86245b3183a1107ecc66512596916"
    end

    on_intel do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.5.1/hush-x86_64-apple-darwin"
      sha256 "2e4f85dc93084c37105019378dae130df6fef288a7252eebcd5ad48562db8a63"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.5.1/hush-aarch64-unknown-linux-gnu"
      sha256 "176d7f282ac40c5de692c5bc71a19d078659aaaa26df803313bbaabc5b5ba3b8"
    end

    on_intel do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.5.1/hush-x86_64-unknown-linux-gnu"
      sha256 "9cd26e1724d728e6f8eefe2352d5d130142a05672b94440c9309af8ad3c99d9d"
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
