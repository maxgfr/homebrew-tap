class Hush < Formula
  desc "Chat and transfer files with post-quantum end-to-end encryption"
  homepage "https://github.com/maxgfr/hush"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.4.0/hush-aarch64-apple-darwin"
      sha256 "9a287455ec710c7bff4c3a423c19ac2c9233a5a0aee4bb7a586ee1bf1ead92dd"
    end

    on_intel do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.4.0/hush-x86_64-apple-darwin"
      sha256 "a3f4fa838b69d74ca7d894cff2f473d592b258ece7514fd867f2a35e968fb7b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.4.0/hush-aarch64-unknown-linux-gnu"
      sha256 "b72813c9463831035cfbf99b26deb8d23e8d4c257d10063ca8588ccbad7240a2"
    end

    on_intel do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.4.0/hush-x86_64-unknown-linux-gnu"
      sha256 "ad1a63baaaedff96d1fafc2ccf3dce99c73619cc67631aa4fde94da1e7ae4c3c"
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
