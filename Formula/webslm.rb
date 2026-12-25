class Webslm < Formula
  desc "Run and serve small Hugging Face language models on the CPU"
  homepage "https://github.com/maxgfr/webslm"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.21.4/webslm-aarch64-apple-darwin"
      sha256 "5f92bf3ca2793fdc5050b3a364221751472c0a3cea400c95dcdcc08edbd48004"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.21.4/webslm-x86_64-apple-darwin"
      sha256 "0bc5c398354a0cb2cb6588e456592d391ef93677f2b9952e15245fa8674eca47"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.21.4/webslm-aarch64-unknown-linux-gnu"
      sha256 "186264f19b2ef374b68770daf0d729d867d110a6f47ec99d498ecf7636530099"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.21.4/webslm-x86_64-unknown-linux-gnu"
      sha256 "d6744aa3fb88f5c34881e735b55a61dd31bdb9473814c5fb9e6fd3c2ce7a9561"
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
