class Harn < Formula
  desc "Run a shell-first coding agent with API models, ChatGPT or the Claude CLI"
  homepage "https://maxgfr.github.io/harn/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/harn/releases/download/v2.4.0/harn-macos-arm64"
      sha256 "29f522244ee2ca327bcee13e8b14fccd20220684309f6db275070bd72cc42cde"
    end

    on_intel do
      url "https://github.com/maxgfr/harn/releases/download/v2.4.0/harn-macos-x64"
      sha256 "48cd92b1ffbe38ccdba7bdd9dfa51a457e9f995f0e6485a46499906ac432b784"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/harn/releases/download/v2.4.0/harn-linux-arm64"
      sha256 "643d69fb24d51b3f4cc184e2acd601a7dd9b315facb3f441d0c562b83b4fdced"
    end

    on_intel do
      url "https://github.com/maxgfr/harn/releases/download/v2.4.0/harn-linux-x64"
      sha256 "a502f9bbe919987549ba23a2315015e8bbf6d1240fabaee70ea859a290f354a0"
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
