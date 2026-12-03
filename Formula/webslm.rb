class Webslm < Formula
  desc "Run and serve small Hugging Face language models on the CPU"
  homepage "https://github.com/maxgfr/webslm"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.12.0/webslm-aarch64-apple-darwin"
      sha256 "edae924222f7088ae156d8d159502ec376e42b23555ed29a99f0a91a8c0f5226"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.12.0/webslm-x86_64-apple-darwin"
      sha256 "e81ac9ff77cb123c28713cc0f55ba624adfca534d3c50c57a10b25d47869bd3f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.12.0/webslm-aarch64-unknown-linux-gnu"
      sha256 "14419f7089bc879968ffd062c874eee0a876a34e9d591e28312ef4573207b3f1"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.12.0/webslm-x86_64-unknown-linux-gnu"
      sha256 "ec03ad9363fefef97aaabde12cbdcf594f4dac2e32aae24140660f04fdcce025"
    end
  end

  def install
    binary = Dir["webslm-*"].first

    if binary.nil?
      opoo "No webslm binary found"
      return
    end

    chmod 0755, binary
    bin.install binary => "webslm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/webslm --version")
    # Lists an empty model cache: no network, no model download.
    ENV["WEBSLM_CACHE_DIR"] = testpath/"cache"
    assert_match "no models in #{testpath}/cache", shell_output("#{bin}/webslm ls 2>&1")
  end
end
