class Hush < Formula
  desc "Chat and transfer files with post-quantum end-to-end encryption"
  homepage "https://github.com/maxgfr/hush"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.3.1/hush-aarch64-apple-darwin"
      sha256 "9c7bcafdccb2f53146e2ad8f48900e36ae46fb2599d809d6b203c1de6b39814e"
    end

    on_intel do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.3.1/hush-x86_64-apple-darwin"
      sha256 "ae2a62ab89a427f30431bb41c58479f35b6c061873f964d6c709a6510d0e4f10"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.3.1/hush-aarch64-unknown-linux-gnu"
      sha256 "a478740f992d73bb20a5204131f43c8b938b81b911bb20076d2fb871bb923f2f"
    end

    on_intel do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.3.1/hush-x86_64-unknown-linux-gnu"
      sha256 "5ed0fc49b69d5b2b4b3659a2108de82216b4944afd33d4210b4d433a3337e10f"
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
