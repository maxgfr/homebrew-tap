class Webslm < Formula
  desc "Run and serve small Hugging Face language models on the CPU"
  homepage "https://github.com/maxgfr/webslm"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.2.0/webslm-aarch64-apple-darwin"
      sha256 "78e579fb2bf2fc7168b73dbc653d73c041b81b18f8a437a694f77204792451da"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.2.0/webslm-x86_64-apple-darwin"
      sha256 "543788c8f38aaf5a6e843df970698dc0245b2e60dffb268cd4ba67090ec2de49"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.2.0/webslm-aarch64-unknown-linux-gnu"
      sha256 "767e92ca78a887e429100029a6402cc8841482d19632f2c8523ba9ace5dd399b"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.2.0/webslm-x86_64-unknown-linux-gnu"
      sha256 "80d25f981f77d43a8d170935d9535095f13d48d8a4f7de1abf43919d18593541"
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
