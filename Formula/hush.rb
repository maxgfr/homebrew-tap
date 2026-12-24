class Hush < Formula
  desc "Chat and transfer files with post-quantum end-to-end encryption"
  homepage "https://github.com/maxgfr/hush"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.3.0/hush-aarch64-apple-darwin"
      sha256 "26fe3f7321059b5db6ca03ae843ba5feb639507847fa29b150c1dd6ef13e5ac1"
    end

    on_intel do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.3.0/hush-x86_64-apple-darwin"
      sha256 "b04d97ac81d1f79447d176d0595dd384e6391e7592a01566e3df4c29ca1dd9a4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.3.0/hush-aarch64-unknown-linux-gnu"
      sha256 "6400e2327ce905736cd7072ea94718874538fc1de6eb1d37a0116a60223b5c60"
    end

    on_intel do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.3.0/hush-x86_64-unknown-linux-gnu"
      sha256 "f5acdb126a43ea7ae6f59a44a1f9057192b58a2377d9006ca0eafa598ca00079"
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
