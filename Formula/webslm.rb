class Webslm < Formula
  desc "Run and serve small Hugging Face language models on the CPU"
  homepage "https://github.com/maxgfr/webslm"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.12.1/webslm-aarch64-apple-darwin"
      sha256 "ee0e474c3f846221cba53e0d2b759a6bd022e53ce684b99251b729d2b8436480"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.12.1/webslm-x86_64-apple-darwin"
      sha256 "0253f169992dc06d8953c29fc4457d55e6e689481f2822d9e29f81b1def1c0a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.12.1/webslm-aarch64-unknown-linux-gnu"
      sha256 "942cc9f4e0224d408d54db2bcd682c59a38766b5a01ff42adeb626f4a22e0684"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.12.1/webslm-x86_64-unknown-linux-gnu"
      sha256 "9993b3bf9aa74d3dcd3988391417244265d66c231f9aeec4b87a2651c15c5b31"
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
