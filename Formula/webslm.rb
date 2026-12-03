class Webslm < Formula
  desc "Run and serve small Hugging Face language models on the CPU"
  homepage "https://github.com/maxgfr/webslm"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.14.0/webslm-aarch64-apple-darwin"
      sha256 "ec46c262e243fb1231cf22ea78bda573f7c80d91d99fc3aca983eb48fdd6810c"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.14.0/webslm-x86_64-apple-darwin"
      sha256 "77af51debbb6660e0c6c675c6b9fd11891340caf16b931ce8b2f0cab02a12221"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/webslm/releases/download/v0.14.0/webslm-aarch64-unknown-linux-gnu"
      sha256 "53bc8d0f3d8517eb59b5a03f14b941af94225f80f51fef4f6b447b244f28acb7"
    end

    on_intel do
      url "https://github.com/maxgfr/webslm/releases/download/v0.14.0/webslm-x86_64-unknown-linux-gnu"
      sha256 "8070100f78400131eb9b9fef3e34facf03fd86ba2da3833a1bab873f282e4fff"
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
