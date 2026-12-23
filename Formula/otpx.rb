class Otpx < Formula
  desc "Generate 2FA codes in the terminal and browser from one encrypted synced vault"
  homepage "https://github.com/maxgfr/otpx"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/otpx/releases/download/v0.5.0/otpx-aarch64-apple-darwin"
      sha256 "2569dc3e2b51116367a03eae81c3ddf60fdecf088a1efbf258f99b2aad51d568"
    end

    on_intel do
      url "https://github.com/maxgfr/otpx/releases/download/v0.5.0/otpx-x86_64-apple-darwin"
      sha256 "0d3e78cdbdc43ac9396c2d49a779eaaf303972959fce6a00bad74d01f56db994"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/otpx/releases/download/v0.5.0/otpx-aarch64-unknown-linux-gnu"
      sha256 "dbf62fbb15443aaedd3a2441456398b15ce7dcd1e6e3982e90e9d19a9a44a888"
    end

    on_intel do
      url "https://github.com/maxgfr/otpx/releases/download/v0.5.0/otpx-x86_64-unknown-linux-gnu"
      sha256 "6d1bf6874bdd40836ee9dedde7aae9340481893ed605baba11a5948ce36ea5b6"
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
