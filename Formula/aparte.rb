class Aparte < Formula
  desc "Read and write the encrypted Aparté AI chat format from the terminal"
  homepage "https://github.com/maxgfr/aparte"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/aparte/releases/download/v1.7.0/aparte-aarch64-apple-darwin"
      sha256 "141fd113baf4d0ed0bb6dd6f17b1ead1f3daaffe38114e3fe63fc2689c709eeb"
    end

    on_intel do
      url "https://github.com/maxgfr/aparte/releases/download/v1.7.0/aparte-x86_64-apple-darwin"
      sha256 "0a7067526b864ab598352f8051da89d2b233a3ac29b8db5343ead9e0dae29a85"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/aparte/releases/download/v1.7.0/aparte-aarch64-unknown-linux-gnu"
      sha256 "7dfa010440883010594232dfcec7826392a5ac2597c147a9932e0b4bd7555042"
    end

    on_intel do
      url "https://github.com/maxgfr/aparte/releases/download/v1.7.0/aparte-x86_64-unknown-linux-gnu"
      sha256 "7a34b8b301a5b91fa3ec32cc80644034f85d03934ae8d00cb7c2ff77c4b4f8df"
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
