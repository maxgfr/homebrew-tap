class Webslm < Formula
  desc "Run and serve small Hugging Face language models on the CPU"
  homepage "https://github.com/maxgfr/webslm"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.11.1/webslm-aarch64-apple-darwin"
      sha256 "ba1f0511e180d626c47562d91f228eb06792a171802cd6240b34b86c0fa49fd8"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.11.1/webslm-x86_64-apple-darwin"
      sha256 "20a35c22afc53374e03891cf351d68325c823be26b69d2b88a272e5d6035591c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.11.1/webslm-aarch64-unknown-linux-gnu"
      sha256 "f1cb2167797af2f6eb27e06956ad265b820f12d94de725036f92687a0da6522c"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.11.1/webslm-x86_64-unknown-linux-gnu"
      sha256 "ac7d21d5a229f50a3511151fd90686f6f85ddcf196acaaf4d0a2c0fa50c82a17"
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
