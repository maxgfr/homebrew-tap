class Pixvault < Formula
  desc "Compress, convert, resize and strip GPS from photos locally, with AI tools"
  homepage "https://github.com/maxgfr/pixvault"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/pixvault/releases/download/v1.3.7/pixvault-macos-arm64"
      sha256 "2589c88330381636b01e2ad22aa28995ca915b655bf4140b0035210144b24bcf"
    end

    on_intel do
      url "https://github.com/maxgfr/pixvault/releases/download/v1.3.7/pixvault-macos-x64"
      sha256 "beab13a500ca760f838ed28f283e95ab2274aa1a5e47f36ce512d5e44ee4a21a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/pixvault/releases/download/v1.3.7/pixvault-linux-arm64"
      sha256 "66865013bea9f5dbcd450bb7e3ff89f385a842378f65779b838784d1061fb178"
    end

    on_intel do
      url "https://github.com/maxgfr/pixvault/releases/download/v1.3.7/pixvault-linux-x64"
      sha256 "ed98908aa7b1d2b8eae9d1594ed2884d24fe039c8dc5c77055e92952cd3c9d21"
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
