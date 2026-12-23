class Veil < Formula
  desc "Transfer files and chat peer-to-peer with end-to-end encryption in Veil rooms"
  homepage "https://github.com/maxgfr/veil"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/veil/releases/download/cli-v1.1.7/veil-aarch64-apple-darwin"
      sha256 "2de82fe30573c92df9bbe599dfab1b020e1b7acf854b7b1b46564aded663bf87"
    end

    on_intel do
      url "https://github.com/maxgfr/veil/releases/download/cli-v1.1.7/veil-x86_64-apple-darwin"
      sha256 "a71f4f18825c9c942d826d32a173843878f5284445361e7a01fd1a2869f340aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/veil/releases/download/cli-v1.1.7/veil-aarch64-unknown-linux-gnu"
      sha256 "cd247a6c64a2a2a546cc84445b9648f51f502accaee67592f46d67d16231d156"
    end

    on_intel do
      url "https://github.com/maxgfr/veil/releases/download/cli-v1.1.7/veil-x86_64-unknown-linux-gnu"
      sha256 "57593e7b8fa528ae8879821891aaef841ec00cfd94596a2c70e1831a9aab7840"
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
