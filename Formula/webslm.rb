class Webslm < Formula
  desc "Run and serve small Hugging Face language models on the CPU"
  homepage "https://github.com/maxgfr/webslm"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.21.1/webslm-aarch64-apple-darwin"
      sha256 "e2e06920b377ad10e8732266dc0159e5006997a55b654b340adadff0e9141c0e"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.21.1/webslm-x86_64-apple-darwin"
      sha256 "f066d20123849d455c38f07a9ef13c1e8b85fe3eee89e63b39c97d2825b3a990"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.21.1/webslm-aarch64-unknown-linux-gnu"
      sha256 "4235f6892aad39f3a38bccf11bdcdd4ca1843e10e7aff8b8e57ab988881133a5"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.21.1/webslm-x86_64-unknown-linux-gnu"
      sha256 "b8fe59aeb58afbb4a8d15fc2fc8a3fee6fb87151b0434427950718252f198b55"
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
