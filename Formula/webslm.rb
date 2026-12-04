class Webslm < Formula
  desc "Run and serve small Hugging Face language models on the CPU"
  homepage "https://github.com/maxgfr/webslm"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.15.1/webslm-aarch64-apple-darwin"
      sha256 "3e2cf2aa9833536ead5bf532a146df4723a131be0c0a3896e962276873556e23"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.15.1/webslm-x86_64-apple-darwin"
      sha256 "6c520df04a7e6c3a4956585cdc4519d5eebbcdab7e346f48c928e8f8748f6df4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.15.1/webslm-aarch64-unknown-linux-gnu"
      sha256 "35ed15ffe1d3be9e87332d090ed6592ae3a958a08b719b2015f424554e08ff02"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.15.1/webslm-x86_64-unknown-linux-gnu"
      sha256 "b54fbf724da58ca4d045654ca2a6ab0435ed00da8df5ed88ac149e4afe17f548"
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
