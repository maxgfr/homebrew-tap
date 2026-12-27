class Webslm < Formula
  desc "Run and serve small Hugging Face language models on the CPU"
  homepage "https://github.com/maxgfr/webslm"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.21.5/webslm-aarch64-apple-darwin"
      sha256 "28cc0525c9b25486aa9f1d11984fc94a5e30154c87e61f7201dde2912296490d"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.21.5/webslm-x86_64-apple-darwin"
      sha256 "2d450f3ff1dc608aed280f917f5117a2a0aea6ccdf1dcd8f5714f949caf3f206"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.21.5/webslm-aarch64-unknown-linux-gnu"
      sha256 "33f56dd92d41842328cbfc1788d02fbe5e1a5f58a2b91634a105bb18c6fa7061"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.21.5/webslm-x86_64-unknown-linux-gnu"
      sha256 "5edf00f60122517adbfb13a030a3fab93f3259a912ac98edd2c4c79016e115f1"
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
