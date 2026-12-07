class Veil < Formula
  desc "Transfer files and chat peer-to-peer with end-to-end encryption in Veil rooms"
  homepage "https://github.com/maxgfr/veil"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/veil/releases/download/cli-v1.1.5/veil-aarch64-apple-darwin"
      sha256 "87e7f4826f57f2d45d87c710050e3f30dea448588de40f0f93d32825e8a1e317"
    end

    on_intel do
      url "https://github.com/maxgfr/veil/releases/download/cli-v1.1.5/veil-x86_64-apple-darwin"
      sha256 "3d68395da53f4647aeea5e5e116e502f22576dc7daae6155679c5df928ec05fa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/veil/releases/download/cli-v1.1.5/veil-aarch64-unknown-linux-gnu"
      sha256 "42f71dc145928e01a3f55dff3c80cff6ebe6491ac7dd74584081e70ed61f3bfa"
    end

    on_intel do
      url "https://github.com/maxgfr/veil/releases/download/cli-v1.1.5/veil-x86_64-unknown-linux-gnu"
      sha256 "fecdcc5328d91d10ef33a04f30e690fb0c50e7d9e6fff09d1ad7cb25e841df48"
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
