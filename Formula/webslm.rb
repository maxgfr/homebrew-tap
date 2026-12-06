class Webslm < Formula
  desc "Run and serve small Hugging Face language models on the CPU"
  homepage "https://github.com/maxgfr/webslm"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.20.0/webslm-aarch64-apple-darwin"
      sha256 "74a2f90ae65c88c1bdbbf96fed72d723a515a9ba636a63f35b8a5cce274220e8"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.20.0/webslm-x86_64-apple-darwin"
      sha256 "39a5a4ac540289f0dbb9f9d99a785307a53aacf23677eae33768d0d85a3bce95"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.20.0/webslm-aarch64-unknown-linux-gnu"
      sha256 "82448c13c693b5fdc6f8010ce53401f379485c55d7836be8c6af2fcf95709c9b"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.20.0/webslm-x86_64-unknown-linux-gnu"
      sha256 "76b26ada22188055ea3268cd45a1dc1bf36cc541e33649ce201db18322bfec2c"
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
