class Aparte < Formula
  desc "Read and write the encrypted Aparté AI chat format from the terminal"
  homepage "https://github.com/maxgfr/aparte"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/aparte/releases/download/v1.6.6/aparte-aarch64-apple-darwin"
      sha256 "1d868de482b3d4227a8d1310efcacdfd80c4ed925fc69bcb6dc3c20998c628d7"
    end

    on_intel do
      url "https://github.com/maxgfr/aparte/releases/download/v1.6.6/aparte-x86_64-apple-darwin"
      sha256 "0fbc627c99b8020eb9e43462c91c810dda498345b5a4fd2ae2e0617845c843b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/aparte/releases/download/v1.6.6/aparte-aarch64-unknown-linux-gnu"
      sha256 "2db7f21a6a80eea55a0db1dcd2f3acddfafaa7a8fb4a04b5bdf1d53bbb70167b"
    end

    on_intel do
      url "https://github.com/maxgfr/aparte/releases/download/v1.6.6/aparte-x86_64-unknown-linux-gnu"
      sha256 "b18751d43745be86fd93a512d8a9911d2b8e70deb9dd214b95a1bd105ee35df4"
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
