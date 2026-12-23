class Hush < Formula
  desc "Chat and transfer files with post-quantum end-to-end encryption"
  homepage "https://github.com/maxgfr/hush"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.2.2/hush-aarch64-apple-darwin"
      sha256 "2df045a20f0de32c2de0ea573d1603c9c3196b6832ef0ddd25e958a303cdd427"
    end

    on_intel do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.2.2/hush-x86_64-apple-darwin"
      sha256 "e176209e3ee6519b9cdad57d9e69c58ebc42f133f8092d4a388c19d2ea2c8cd6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.2.2/hush-aarch64-unknown-linux-gnu"
      sha256 "3ddd0c9869504499ac83864cdd88373b6302ad638edf9ed92cedcf7fb55a6019"
    end

    on_intel do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.2.2/hush-x86_64-unknown-linux-gnu"
      sha256 "fa40ba1721719d7c4bc37dd10dec93322a7f8b77cd7b54a6ab7f5d67e9a4b8ce"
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
