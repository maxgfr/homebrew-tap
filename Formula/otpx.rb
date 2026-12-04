class Otpx < Formula
  desc "Generate 2FA codes in the terminal and browser from one encrypted synced vault"
  homepage "https://github.com/maxgfr/otpx"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/otpx/releases/download/v0.4.2/otpx-aarch64-apple-darwin"
      sha256 "fce36c9858f2197dd0bd930c495864958a445f2868c23faa89538ebe0f510d95"
    end

    on_intel do
      url "https://github.com/maxgfr/otpx/releases/download/v0.4.2/otpx-x86_64-apple-darwin"
      sha256 "b4e3b5129e357c97c1955ea66896816fa7841f0c8a34622f3b1bb851986991ad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/otpx/releases/download/v0.4.2/otpx-aarch64-unknown-linux-gnu"
      sha256 "97c9d09958e55b8df08dba4c46ceab6e406df19a34bd78705ea5791da9fca236"
    end

    on_intel do
      url "https://github.com/maxgfr/otpx/releases/download/v0.4.2/otpx-x86_64-unknown-linux-gnu"
      sha256 "330e5921bb7f78f8d46cf2a3b22ee8d34386269492fac5e5dc4e64359eaec147"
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
