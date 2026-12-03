class Webslm < Formula
  desc "Run and serve small Hugging Face language models on the CPU"
  homepage "https://github.com/maxgfr/webslm"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.15.0/webslm-aarch64-apple-darwin"
      sha256 "399abae8b495953d753e2f14b29c5a36c53b0b4ce37e85bfd14d67b75a1b168f"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.15.0/webslm-x86_64-apple-darwin"
      sha256 "e0830b4e4144c998a3a79d4a064e690713c75d697b5b024775158bf7c0c23f12"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.15.0/webslm-aarch64-unknown-linux-gnu"
      sha256 "e26e4531dc47cd227c91369b59822b5979e6887e27d1ba986b548930c3934340"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.15.0/webslm-x86_64-unknown-linux-gnu"
      sha256 "850aaf659f7081ce5300f0ec454a97040a4286d0e9904eadce01c4750e3cbdde"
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
