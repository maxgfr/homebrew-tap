class Webslm < Formula
  desc "Run and serve small Hugging Face language models on the CPU"
  homepage "https://github.com/maxgfr/webslm"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.19.1/webslm-aarch64-apple-darwin"
      sha256 "4ad62e8fd35fee67e80d7aa2a1dcd9bc9729c7bfbdf82466211d253f7afa95f9"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.19.1/webslm-x86_64-apple-darwin"
      sha256 "8ccdf201f40c512fce780029c3480eb26fee286313e53c73a17d42bed9050766"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.19.1/webslm-aarch64-unknown-linux-gnu"
      sha256 "58460d64c73f261d4e96c3e45ac5f14d8a27ca4c2d6be6868e67a3dc1b329949"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.19.1/webslm-x86_64-unknown-linux-gnu"
      sha256 "50275fe88a42522d393c6ceaaac90e6e8d3bd88df983cb7d0e7beb54f3ee0334"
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
