class Webslm < Formula
  desc "Run and serve small Hugging Face language models on the CPU"
  homepage "https://github.com/maxgfr/webslm"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.1.0/webslm-aarch64-apple-darwin"
      sha256 "2a03dd66b78df06ca0e034fb5a01bb61c0e1da2e5467817392c10f0789838c9d"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.1.0/webslm-x86_64-apple-darwin"
      sha256 "df23948578ff0daceaab17f7ce50f2879c4603d25d8966742e9f196527bda2ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.1.0/webslm-aarch64-unknown-linux-gnu"
      sha256 "64a3d9964ea3da5519579cb365fa689cba4a30c9092a0c9ced8565bcfa46fbda"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.1.0/webslm-x86_64-unknown-linux-gnu"
      sha256 "7ae17dc5b4ad2269d783c611dda99eb036351b96de88b6df7e475e05fba7c732"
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
