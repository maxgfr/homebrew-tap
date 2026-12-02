class Webslm < Formula
  desc "Run and serve small Hugging Face language models on the CPU"
  homepage "https://github.com/maxgfr/webslm"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.5.0/webslm-aarch64-apple-darwin"
      sha256 "ea75d9461cbe0c623c99fb136ef1135c6396f30b104ae7cbb9f0f4dd4fc0af16"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.5.0/webslm-x86_64-apple-darwin"
      sha256 "e3220fefe290391908a13d899f58254683e79ba16a77c6942adfdf8e39645272"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.5.0/webslm-aarch64-unknown-linux-gnu"
      sha256 "d88c0006746815bb5768af9ee1bfe5497bb9f36860ab6c55bc5ec593c4ac469f"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.5.0/webslm-x86_64-unknown-linux-gnu"
      sha256 "175506ef7b0c2bd3e50b41b9232d320cb0568c473e91d497c799ba9e5c87050f"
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
