class Harn < Formula
  desc "Run a shell-first coding agent with API models, ChatGPT or the Claude CLI"
  homepage "https://harn.maxgfr.fr/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/harn/releases/download/v2.6.1/harn-macos-arm64"
      sha256 "1d1288dc70c4633194dc553ec7b06b3de1bb44f1ff572f40025ed1190d75b97a"
    end

    on_intel do
      url "https://github.com/maxgfr/harn/releases/download/v2.6.1/harn-macos-x64"
      sha256 "f86c4bc7c239e851360d19250674d167b0682defe39d3e25b749ac0151290274"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/harn/releases/download/v2.6.1/harn-linux-arm64"
      sha256 "1e85b9d6c33b775105173bc666f0806df09da4198f74d41f3dc8d6367fc06973"
    end

    on_intel do
      url "https://github.com/maxgfr/harn/releases/download/v2.6.1/harn-linux-x64"
      sha256 "d0ee7d35802dda8f9042b541a934317a79406577332a86d13133cd6d9ea53aab"
    end
  end

  def install
    binary = Dir["harn-*"].first

    odie "No harn binary found" if binary.nil?

    chmod 0755, binary
    bin.install binary => "harn"
  end

  test do
    assert_match "harn #{version}", shell_output("#{bin}/harn --version")
  end
end
