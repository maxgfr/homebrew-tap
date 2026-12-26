class Otpx < Formula
  desc "Generate 2FA codes in the terminal and browser from one encrypted synced vault"
  homepage "https://github.com/maxgfr/otpx"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/otpx/releases/download/v0.5.2/otpx-aarch64-apple-darwin"
      sha256 "e71b5d69855c7bded410912f0ae32732cd2088cc3fa5ad259b68e7c777b3d669"
    end

    on_intel do
      url "https://github.com/maxgfr/otpx/releases/download/v0.5.2/otpx-x86_64-apple-darwin"
      sha256 "065d40a701a82c3ee424edd5595f0fe5ce314c04716e40aa371e5cee072466b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/otpx/releases/download/v0.5.2/otpx-aarch64-unknown-linux-gnu"
      sha256 "8f6a3856a55b05eaf1b3c15bd400f318f4543208115c8c65dea697b4d45e194e"
    end

    on_intel do
      url "https://github.com/maxgfr/otpx/releases/download/v0.5.2/otpx-x86_64-unknown-linux-gnu"
      sha256 "652da95381a00fe928b40e6262f98abe4ddaefc633d23476787b67af18c7ee93"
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
