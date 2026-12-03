class Webslm < Formula
  desc "Run and serve small Hugging Face language models on the CPU"
  homepage "https://github.com/maxgfr/webslm"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.13.1/webslm-aarch64-apple-darwin"
      sha256 "863bbd3a3b6361fd91c85e4c332d90f9849eab325cde09f2de4527220380f826"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.13.1/webslm-x86_64-apple-darwin"
      sha256 "08b9092c1ac596deafaf27f3a6711e424badef637a1fe07b02825c018629782b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.13.1/webslm-aarch64-unknown-linux-gnu"
      sha256 "28984d8ef15dafb91b24a7a22d16c8c37dad64acfe5b271b5a7d4cdf2b7649db"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.13.1/webslm-x86_64-unknown-linux-gnu"
      sha256 "968b9b3f81b97c7db3fffc5eae7597786690e4915430affe891d145821d59562"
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
