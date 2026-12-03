class Webslm < Formula
  desc "Run and serve small Hugging Face language models on the CPU"
  homepage "https://github.com/maxgfr/webslm"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.12.2/webslm-aarch64-apple-darwin"
      sha256 "039a318093fed2f4bafc6f12a26135b78c444c1237f1acbf21f89678cab06f99"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.12.2/webslm-x86_64-apple-darwin"
      sha256 "8493e7a4f8dd9ce68c959c1d66bef74b51a96756464e01b34b9315df19ac4624"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.12.2/webslm-aarch64-unknown-linux-gnu"
      sha256 "68427534f9731a0908155ab5ac5e939ebcfefdd25bcf4d5cbe20ce580618a3bf"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.12.2/webslm-x86_64-unknown-linux-gnu"
      sha256 "cae804fcf351dd51b84748f8dcd58c74812576701e9533c6c0a40da570786027"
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
