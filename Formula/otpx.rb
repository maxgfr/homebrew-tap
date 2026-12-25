class Otpx < Formula
  desc "Generate 2FA codes in the terminal and browser from one encrypted synced vault"
  homepage "https://github.com/maxgfr/otpx"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/otpx/releases/download/v0.5.1/otpx-aarch64-apple-darwin"
      sha256 "7a5692ca32e9a0dade2ebf7c7c54d2b286b3c562758aa28d4b0052d7ca0e1d64"
    end

    on_intel do
      url "https://github.com/maxgfr/otpx/releases/download/v0.5.1/otpx-x86_64-apple-darwin"
      sha256 "cab2377c6d9e6a411d614a947f27c33dc16541d3bb07d7de306ce6413e405660"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/otpx/releases/download/v0.5.1/otpx-aarch64-unknown-linux-gnu"
      sha256 "8aa7dd647e29d6805170db2784d95a607b2c52768dd59063c80dfaa6c8dd67cf"
    end

    on_intel do
      url "https://github.com/maxgfr/otpx/releases/download/v0.5.1/otpx-x86_64-unknown-linux-gnu"
      sha256 "05b145f5809ad95a63863f9caf777f2848fa769fb252b1ba1bbcd26701aedd4f"
    end
  end

  def install
    binary = Dir["otpx-*"].first

    if binary.nil?
      opoo "No otpx binary found"
      return
    end

    chmod 0755, binary
    bin.install binary => "otpx"
    generate_completions_from_executable(bin/"otpx", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/otpx --version")
    # Offline self-check: RFC vectors, vault encryption, every format, share links, QR codes.
    assert_match "selftest ok", shell_output("#{bin}/otpx selftest")
    # A throwaway vault (keys in a file, not the keychain) gives the RFC 6238 code at T=59.
    ENV["OTPX_CONFIG_DIR"] = (testpath/"config").to_s
    ENV["OTPX_DATA_DIR"] = (testpath/"data").to_s
    ENV["OTPX_KEYCHAIN"] = "0"
    ENV["OTPX_NO_INPUT"] = "1"
    pipe_output("#{bin}/otpx init --password-stdin", "brew test passphrase\n", 0)
    ENV["OTPX_PASSWORD"] = "brew test passphrase"
    system bin/"otpx", "--offline", "add",
           "otpauth://totp/Test:rfc?secret=GEZDGNBVGY3TQOJQGEZDGNBVGY3TQOJQ&digits=8&issuer=Test"
    ENV["OTPX_NOW"] = "59"
    assert_equal "94287082", shell_output("#{bin}/otpx code test").strip
  end
end
