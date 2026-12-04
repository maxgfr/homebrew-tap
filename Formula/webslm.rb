class Webslm < Formula
  desc "Run and serve small Hugging Face language models on the CPU"
  homepage "https://github.com/maxgfr/webslm"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.16.0/webslm-aarch64-apple-darwin"
      sha256 "f06e34c23f5a78595609f6cff43d20142d959054e2b700163dcf0f5fb4b3d600"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.16.0/webslm-x86_64-apple-darwin"
      sha256 "916c650650e3105c36aad81d2a981446b2ca678d812758a79de5c41cf0dd5eae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.16.0/webslm-aarch64-unknown-linux-gnu"
      sha256 "ee462dd9c703a2dba345ab96ff817139a8922eaa0de5d1d492e1bf0d991c5f1e"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.16.0/webslm-x86_64-unknown-linux-gnu"
      sha256 "c3108557939548f969b0445a1d4d6c4c64578f5e7670d9526afde6be9a0dfed5"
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
