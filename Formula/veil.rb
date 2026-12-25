class Veil < Formula
  desc "Transfer files and chat peer-to-peer with end-to-end encryption in Veil rooms"
  homepage "https://github.com/maxgfr/veil"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/veil/releases/download/cli-v1.2.1/veil-aarch64-apple-darwin"
      sha256 "a0431bb07f4ce76e327c170874fc67ebc80a4bc1a06e3926fa2752ff2d2e6d98"
    end

    on_intel do
      url "https://github.com/maxgfr/veil/releases/download/cli-v1.2.1/veil-x86_64-apple-darwin"
      sha256 "8af0c36d9e330e35f58a8b9d69b890b50194c7a660ee4e8b13c0d98bf2da6713"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/veil/releases/download/cli-v1.2.1/veil-aarch64-unknown-linux-gnu"
      sha256 "18eb4e0aefb44e36a46d4a4525cfb3bfa03b503b2ef1e6efe9c5538a63d1ea01"
    end

    on_intel do
      url "https://github.com/maxgfr/veil/releases/download/cli-v1.2.1/veil-x86_64-unknown-linux-gnu"
      sha256 "d5689e04e43e08d962efe453c9cedf61a96693c31e6620359f23cfde7a2518cb"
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
