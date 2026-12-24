class Veil < Formula
  desc "Transfer files and chat peer-to-peer with end-to-end encryption in Veil rooms"
  homepage "https://github.com/maxgfr/veil"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/veil/releases/download/cli-v1.2.0/veil-aarch64-apple-darwin"
      sha256 "fb0a4623c8da194776aa6d9aed03c47214ca925991a918bae0028345c35d51d0"
    end

    on_intel do
      url "https://github.com/maxgfr/veil/releases/download/cli-v1.2.0/veil-x86_64-apple-darwin"
      sha256 "c67edcb5c79c67b7baf8dfff26de08b125882bbd7c1a3848544097594904a019"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/veil/releases/download/cli-v1.2.0/veil-aarch64-unknown-linux-gnu"
      sha256 "71e86b9251be6f1399f950a3897affcab958bde2c6f32c6a65bff39dc6ae3c60"
    end

    on_intel do
      url "https://github.com/maxgfr/veil/releases/download/cli-v1.2.0/veil-x86_64-unknown-linux-gnu"
      sha256 "71eb0391e1c3a2e3b8da2f2ef458dc97ab381578d572888dc769ceca35896589"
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
