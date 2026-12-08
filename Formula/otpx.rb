class Otpx < Formula
  desc "Generate 2FA codes in the terminal and browser from one encrypted synced vault"
  homepage "https://github.com/maxgfr/otpx"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/otpx/releases/download/v0.4.4/otpx-aarch64-apple-darwin"
      sha256 "a67e232e60bc3ac1ed1c4b32aea846287143709630aa737f357dbf47d54c8f5c"
    end

    on_intel do
      url "https://github.com/maxgfr/otpx/releases/download/v0.4.4/otpx-x86_64-apple-darwin"
      sha256 "3e0f6f22d12ea7be4cb330e92bf2575f36301fa347f6bdc0e1bd46fd3d594251"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/otpx/releases/download/v0.4.4/otpx-aarch64-unknown-linux-gnu"
      sha256 "666046947bdce0bdbe7eb7275368f34521af5a2630a5736a01fbd046f04fead7"
    end

    on_intel do
      url "https://github.com/maxgfr/otpx/releases/download/v0.4.4/otpx-x86_64-unknown-linux-gnu"
      sha256 "206d2fcf15b2c0106661217e567bbcd27c5f0694baeda7288d305d100ed76ee3"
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
