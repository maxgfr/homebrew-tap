class Veil < Formula
  desc "Transfer files and chat peer-to-peer with end-to-end encryption in Veil rooms"
  homepage "https://github.com/maxgfr/veil"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/veil/releases/download/cli-v1.1.3/veil-aarch64-apple-darwin"
      sha256 "61a92a155e5b921d76689fd08c34819ae750ea81fe6170e20261b4fb4f47e7e7"
    end

    on_intel do
      url "https://github.com/maxgfr/veil/releases/download/cli-v1.1.3/veil-x86_64-apple-darwin"
      sha256 "541c38d8819560401817d5909819075d2084522d3b74949d5cca6cf254bbe25e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/veil/releases/download/cli-v1.1.3/veil-aarch64-unknown-linux-gnu"
      sha256 "c27d203322143916fcb24b0e84e918e4e7707990ec2e916706c12b7049f2ba7a"
    end

    on_intel do
      url "https://github.com/maxgfr/veil/releases/download/cli-v1.1.3/veil-x86_64-unknown-linux-gnu"
      sha256 "7b064646905075202d1a244b72ac87f2bd04f1b98d72758852e4b584c770f13a"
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
