class Otpx < Formula
  desc "Generate 2FA codes in the terminal and browser from one encrypted synced vault"
  homepage "https://github.com/maxgfr/otpx"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/otpx/releases/download/v0.4.5/otpx-aarch64-apple-darwin"
      sha256 "f2fda87212479a79dfb998b3057308961831eb0211dd21c923689af259cd84fa"
    end

    on_intel do
      url "https://github.com/maxgfr/otpx/releases/download/v0.4.5/otpx-x86_64-apple-darwin"
      sha256 "22770bdd6c34a03769ba580dd82e6b066abf92cd27f06a80f35ad36f595e7fbd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/otpx/releases/download/v0.4.5/otpx-aarch64-unknown-linux-gnu"
      sha256 "da72b24f8a3347e09aea38d799d41d39992ba073c01ad1424642f19b62622929"
    end

    on_intel do
      url "https://github.com/maxgfr/otpx/releases/download/v0.4.5/otpx-x86_64-unknown-linux-gnu"
      sha256 "8aec00cf8d7c24037d1e49c98afae7b66fc87f4930e710cfb94267ea2c544047"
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
