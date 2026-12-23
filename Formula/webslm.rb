class Webslm < Formula
  desc "Run and serve small Hugging Face language models on the CPU"
  homepage "https://github.com/maxgfr/webslm"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.20.2/webslm-aarch64-apple-darwin"
      sha256 "941521186b0952a6f068d7baf9f64f313120e59023ac7e3d922cf042503f6c40"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.20.2/webslm-x86_64-apple-darwin"
      sha256 "c2934597ee2497a77286c4ac145475a18379371801a085cb1333c288f07799aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.20.2/webslm-aarch64-unknown-linux-gnu"
      sha256 "d82d81306a6068addae8ff1b4e8c85832cf6debb104f2162a30cbe138c9547bc"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.20.2/webslm-x86_64-unknown-linux-gnu"
      sha256 "2f3e64a973d0b8d1102040da0d5a43bf932fc291bb4700428d439e5ee91cbeab"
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
