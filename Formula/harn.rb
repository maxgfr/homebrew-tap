class Harn < Formula
  desc "Run a shell-first coding agent with API models, ChatGPT or the Claude CLI"
  homepage "https://maxgfr.github.io/harn/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/harn/releases/download/v2.2.0/harn-macos-arm64"
      sha256 "feed08515a802cfb9c6a936c283d25e570334d2265c1a019effdb5a8be633d59"
    end

    on_intel do
      url "https://github.com/maxgfr/harn/releases/download/v2.2.0/harn-macos-x64"
      sha256 "c8420c776d4cb04590b21656530c456e22b6628f11351d60c4e7188fcbdf04ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/harn/releases/download/v2.2.0/harn-linux-arm64"
      sha256 "681067b8163d4ebe4591bb561e88ba46889563ecc7fe346158916c68ecbba8d3"
    end

    on_intel do
      url "https://github.com/maxgfr/harn/releases/download/v2.2.0/harn-linux-x64"
      sha256 "446dd00c1616216ecb33b1f495e12d99bf888fe7425a8f0f68c798ccbb24033d"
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
