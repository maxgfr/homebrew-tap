class Harn < Formula
  desc "Run a shell-first coding agent with API models, ChatGPT or the Claude CLI"
  homepage "https://maxgfr.github.io/harn/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/harn/releases/download/v2.3.0/harn-macos-arm64"
      sha256 "f6c4542ea2f744c659df2cf5bf8d1939c8372694343adbb0b46cdcafb8a3479a"
    end

    on_intel do
      url "https://github.com/maxgfr/harn/releases/download/v2.3.0/harn-macos-x64"
      sha256 "231ebe0724767f029e0ea257f6976221d3bf07bbd7daa140866fb7d7549548db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/harn/releases/download/v2.3.0/harn-linux-arm64"
      sha256 "2770fad21446fc399c030cd77169d2cb36782b5a079c6bc4dec9db2468540472"
    end

    on_intel do
      url "https://github.com/maxgfr/harn/releases/download/v2.3.0/harn-linux-x64"
      sha256 "8957d5f5c7fa885d1f85a2b2106334e9cad1c448d4b697b460628890e4ba3d53"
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
