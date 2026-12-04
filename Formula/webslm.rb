class Webslm < Formula
  desc "Run and serve small Hugging Face language models on the CPU"
  homepage "https://github.com/maxgfr/webslm"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.18.0/webslm-aarch64-apple-darwin"
      sha256 "484e2dc6f8b9836d8770f5eadcd5577e9b284fddd1936bd548e34cad4056a044"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.18.0/webslm-x86_64-apple-darwin"
      sha256 "0fb681bbeef17682830b1ce67e73cd40c8ffeaf12d02388620b9a64ec8856947"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.18.0/webslm-aarch64-unknown-linux-gnu"
      sha256 "00d60269de93f10a92494034b15e709f83e972743937dea8025fcb134682c083"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.18.0/webslm-x86_64-unknown-linux-gnu"
      sha256 "b390f24d9c6322eb9c2f2b2cb2512a702768d25f5d1b639015a1299369b76835"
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
