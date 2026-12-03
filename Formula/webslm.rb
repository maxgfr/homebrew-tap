class Webslm < Formula
  desc "Run and serve small Hugging Face language models on the CPU"
  homepage "https://github.com/maxgfr/webslm"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.13.0/webslm-aarch64-apple-darwin"
      sha256 "514dc7d189980155d391287b51ec5b3b2d74bdc8aff5a10257e968b01b0d3fa6"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.13.0/webslm-x86_64-apple-darwin"
      sha256 "a4a19b8024422bc835269c27c48eaf32a08936109781050121add1bd3b359747"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.13.0/webslm-aarch64-unknown-linux-gnu"
      sha256 "8b10a8e9af477d04c8abc51b47a4473b3c99f647d60e67b54730dabaa4a19a72"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.13.0/webslm-x86_64-unknown-linux-gnu"
      sha256 "b174bb47940a02153f31ba3d899116bd55b8df28f07847cc37c48902ec77ac7b"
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
