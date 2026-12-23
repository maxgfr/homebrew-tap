class Webslm < Formula
  desc "Run and serve small Hugging Face language models on the CPU"
  homepage "https://github.com/maxgfr/webslm"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.20.3/webslm-aarch64-apple-darwin"
      sha256 "17343c285b117ccf613758570c80e43200204c848adf3fb5945c99fc37b38611"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.20.3/webslm-x86_64-apple-darwin"
      sha256 "22f317d066e88007502498aaed43d39d212d52fcfbffe68904456c632529e370"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.20.3/webslm-aarch64-unknown-linux-gnu"
      sha256 "28b93f811b374ffcb68f3acef215bf977ec4482f89eea86c0faa7589f4dc7378"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.20.3/webslm-x86_64-unknown-linux-gnu"
      sha256 "551e24434a5259a4b8ca5d5a17541a415f517a79390da40d96a6991d1cb77473"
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
