class Otpx < Formula
  desc "Generate 2FA codes in the terminal and browser from one encrypted synced vault"
  homepage "https://github.com/maxgfr/otpx"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/otpx/releases/download/v0.4.3/otpx-aarch64-apple-darwin"
      sha256 "e8442e12eb681dc147cc57f0cd9062616ba56318423cb2934ab2315decda844f"
    end

    on_intel do
      url "https://github.com/maxgfr/otpx/releases/download/v0.4.3/otpx-x86_64-apple-darwin"
      sha256 "177c6c04b6b805cd66424d164946ab4830f679ecd950500b527ae4bd2e07f7e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/otpx/releases/download/v0.4.3/otpx-aarch64-unknown-linux-gnu"
      sha256 "ab367ce1180f450e06ed28caeda61f86cdc74621a27ae2b70c8a1a02ee4de478"
    end

    on_intel do
      url "https://github.com/maxgfr/otpx/releases/download/v0.4.3/otpx-x86_64-unknown-linux-gnu"
      sha256 "0844e325fa4635bf437b02a4e795a9b11257f75b49a57a9d4c0390751c31285c"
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
