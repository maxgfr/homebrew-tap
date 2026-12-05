class Hush < Formula
  desc "Chat and transfer files with post-quantum end-to-end encryption"
  homepage "https://github.com/maxgfr/hush"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.1.5/hush-aarch64-apple-darwin"
      sha256 "8b56200c452ec0c26707f74d391dc36c2027dcb84ab7cc8dee42b3cd1e11b1fe"
    end

    on_intel do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.1.5/hush-x86_64-apple-darwin"
      sha256 "de21e9f6ebd11dd2a4f5484f0d506ab2361abf3cd575251447dabcbf4b680a4b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.1.5/hush-aarch64-unknown-linux-gnu"
      sha256 "ce71fc37a7c974d714afd1271fd7e3b6cc3885b1e78d14d636d0e6943bd72010"
    end

    on_intel do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.1.5/hush-x86_64-unknown-linux-gnu"
      sha256 "4ca12242259954560cdce89e5d2ca7efe1ed4ff85615c710f1118476e4ea7557"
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
