class Hush < Formula
  desc "Chat and transfer files with post-quantum end-to-end encryption"
  homepage "https://github.com/maxgfr/hush"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.5.0/hush-aarch64-apple-darwin"
      sha256 "1716e7e862b0f29aeb2d8a69b63a9ecb441cbd50d3cccc06baf3170a9786dcda"
    end

    on_intel do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.5.0/hush-x86_64-apple-darwin"
      sha256 "fac1eb63827c92d5db5777260f3f0aaaf7dfda5b49f993add50b34ea50a390eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.5.0/hush-aarch64-unknown-linux-gnu"
      sha256 "d6b7fc65c2b91d0610dc3a6f9929780afaa1d274ba0b8b67848a1d76ddfe192b"
    end

    on_intel do
      url "https://github.com/maxgfr/hush/releases/download/cli-v4.5.0/hush-x86_64-unknown-linux-gnu"
      sha256 "326e4041ec41a4db25b84c39775a958089513610e59964082692559f32d4eb04"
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
