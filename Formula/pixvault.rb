class Pixvault < Formula
  desc "Compress, convert, resize and strip GPS from photos locally, with AI tools"
  homepage "https://github.com/maxgfr/pixvault"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/pixvault/releases/download/v1.5.0/pixvault-macos-arm64"
      sha256 "289536c6f79472028864b48d0d4966ce3c5a455db340f5d6073b9e7d0a356be8"
    end

    on_intel do
      url "https://github.com/maxgfr/pixvault/releases/download/v1.5.0/pixvault-macos-x64"
      sha256 "25851d0f706587b348495cba5ce1fb481a50805f26b8bc58eb3debeaf0683820"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/pixvault/releases/download/v1.5.0/pixvault-linux-arm64"
      sha256 "181543db69743ae82709c953a7bbb535d4821beca0de0e1273a67c0691dfd267"
    end

    on_intel do
      url "https://github.com/maxgfr/pixvault/releases/download/v1.5.0/pixvault-linux-x64"
      sha256 "8f36edd6c1dd2d454c574da4e75e21c762c3809ca4f644714afb5f43b0ed3fc5"
    end
  end

  def install
    binary = Dir["pixvault-*"].first
    odie "No pixvault binary found" if binary.nil?

    chmod 0755, binary
    bin.install binary => "pixvault"
  end

  def caveats
    <<~EOS
      The AI tools (remove-bg, upscale, blur-faces, erase, describe, smart-crop)
      download their model once, checked against its SHA-256, into
      #{OS.mac? ? "~/Library/Caches/pixvault" : "~/.cache/pixvault"} (PIXVAULT_CACHE overrides it).
      `pixvault models` lists and removes them. Nothing else touches the network.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/pixvault --version").strip
    # Offline: a 4×3 PNG converted to JPEG, then read back.
    png = "iVBORw0KGgoAAAANSUhEUgAAAAQAAAADCAIAAAA7ljmRAAAAEElEQVR4nGM4YaMBRww4OQAZ7g4RX8PtlgAAAABJRU5ErkJggg=="
    (testpath/"in.png").binwrite(png.unpack1("m"))
    system bin/"pixvault", "convert", "--to", "jpeg", testpath/"in.png", "-o", testpath, "--quiet"
    info = shell_output("#{bin}/pixvault inspect --json #{testpath}/in.jpg")
    assert_match '"format": "jpeg"', info
    assert_match '"width": 4', info
  end
end
