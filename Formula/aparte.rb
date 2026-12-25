class Aparte < Formula
  desc "Read and write the encrypted Aparté AI chat format from the terminal"
  homepage "https://github.com/maxgfr/aparte"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/aparte/releases/download/v1.8.0/aparte-aarch64-apple-darwin"
      sha256 "a0e106e6d4dadcfd27f2b0cfc50d14735a0d3d812b0cb8ba2d31fa457e3c6954"
    end

    on_intel do
      url "https://github.com/maxgfr/aparte/releases/download/v1.8.0/aparte-x86_64-apple-darwin"
      sha256 "30f463174eedfbe84fc7b1469ec1d28622525dae4ca97a1836408633f0d9f6db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/aparte/releases/download/v1.8.0/aparte-aarch64-unknown-linux-gnu"
      sha256 "639bfe02f1836efc50528ca0a1b70ffdd2ab9318a35add35c73cfe0ddd0c2a94"
    end

    on_intel do
      url "https://github.com/maxgfr/aparte/releases/download/v1.8.0/aparte-x86_64-unknown-linux-gnu"
      sha256 "e714989a268183ed7d890dfc16f3a863275cf9e268f78f42ecd409cfbbf473d7"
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
