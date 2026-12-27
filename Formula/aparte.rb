class Aparte < Formula
  desc "Read and write the encrypted Aparté AI chat format from the terminal"
  homepage "https://github.com/maxgfr/aparte"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/aparte/releases/download/v1.8.1/aparte-aarch64-apple-darwin"
      sha256 "f57a9d10425ec2e1a7e1bdee57984f0c81c2a2cb5678ac133e2ce2e9d5222716"
    end

    on_intel do
      url "https://github.com/maxgfr/aparte/releases/download/v1.8.1/aparte-x86_64-apple-darwin"
      sha256 "1845b82acae7925715eb1a3b51f74014654eb5341de8c2c272ced79f87b46e43"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/aparte/releases/download/v1.8.1/aparte-aarch64-unknown-linux-gnu"
      sha256 "9900ede10ad0ff3a7266ce381d79404b2f7be81e83167dc71c7222568e2eb781"
    end

    on_intel do
      url "https://github.com/maxgfr/aparte/releases/download/v1.8.1/aparte-x86_64-unknown-linux-gnu"
      sha256 "d4c736ed126f2b4977644ebcb59514f6b932cb1d73df3cc6a6753d597b329f0f"
    end
  end

  def install
    binary = Dir["aparte-*"].first

    if binary.nil?
      opoo "No aparte binary found"
      return
    end

    chmod 0755, binary
    bin.install binary => "aparte"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aparte --version")
    # Offline self-check of the aparte/1 format and crypto: no key, no network, no files.
    assert_match "selftest: all checks passed", shell_output("#{bin}/aparte selftest")
    assert_match '{"event":"selftest","ok":true}', shell_output("#{bin}/aparte --json selftest")
  end
end
