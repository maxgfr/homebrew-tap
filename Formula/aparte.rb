class Aparte < Formula
  desc "Read and write the encrypted Aparté AI chat format from the terminal"
  homepage "https://github.com/maxgfr/aparte"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/aparte/releases/download/v1.6.4/aparte-aarch64-apple-darwin"
      sha256 "86b1f45955c0998a1b8b71b9374e6d4ed7a0777f795f808243b2d3d2125fc869"
    end

    on_intel do
      url "https://github.com/maxgfr/aparte/releases/download/v1.6.4/aparte-x86_64-apple-darwin"
      sha256 "615b45fe6a567e82b88c6ae17cbc7850203d72fdb7937dc8bb7d4115f288e56b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/aparte/releases/download/v1.6.4/aparte-aarch64-unknown-linux-gnu"
      sha256 "65f5759732e6f07d7fee18409f3c1b3d0aab3ff1fef306f816f25c4c69b1323a"
    end

    on_intel do
      url "https://github.com/maxgfr/aparte/releases/download/v1.6.4/aparte-x86_64-unknown-linux-gnu"
      sha256 "594b58bd1371ce589b70c303852e31f63503a1ed4ff5bdb8ff64ff64a16400cc"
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
