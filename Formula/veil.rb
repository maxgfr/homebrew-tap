class Veil < Formula
  desc "Transfer files and chat peer-to-peer with end-to-end encryption in Veil rooms"
  homepage "https://github.com/maxgfr/veil"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/veil/releases/download/cli-v1.1.6/veil-aarch64-apple-darwin"
      sha256 "ec220f31cdc304e476a4bddb256e28ee1de605fff422edb1c6a37da6273abb10"
    end

    on_intel do
      url "https://github.com/maxgfr/veil/releases/download/cli-v1.1.6/veil-x86_64-apple-darwin"
      sha256 "d51ef70062f59d0c1e53db7f0ceff75bbeae359486210db9552f09c20028901b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/veil/releases/download/cli-v1.1.6/veil-aarch64-unknown-linux-gnu"
      sha256 "ccfdadd0681c2f1d6d6bd447427af45a696cc92578b26ba45ea5d8e72d063968"
    end

    on_intel do
      url "https://github.com/maxgfr/veil/releases/download/cli-v1.1.6/veil-x86_64-unknown-linux-gnu"
      sha256 "f8687e30c695a6c9e2d76308c10498c243cf9e70b6b69b72d943f41e111f1f48"
    end
  end

  def install
    binary = Dir["veil-*"].first

    if binary.nil?
      opoo "No veil binary found"
      return
    end

    chmod 0755, binary
    bin.install binary => "veil"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/veil --version")
    # A fresh room link, generated offline: the same format the web app opens.
    assert_match %r{^https://maxgfr\.github\.io/veil/#[A-Za-z0-9_-]{43}$}, shell_output("#{bin}/veil new").strip
  end
end
