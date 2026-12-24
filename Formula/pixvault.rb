class Pixvault < Formula
  desc "Compress, convert, resize and strip GPS from photos locally, with AI tools"
  homepage "https://github.com/maxgfr/pixvault"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/pixvault/releases/download/v1.4.0/pixvault-macos-arm64"
      sha256 "f9c92c9bd684ddd1fb89bddcf4ebd786fc25f0d7b82d4e17c332d097d172669f"
    end

    on_intel do
      url "https://github.com/maxgfr/pixvault/releases/download/v1.4.0/pixvault-macos-x64"
      sha256 "5a20a8eeafcaab51da13739d4aaf9c7fbf9c2ff62ed66171e642fa0ef3a5498c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/pixvault/releases/download/v1.4.0/pixvault-linux-arm64"
      sha256 "06f20510d4eeea2ebf7ff3b79e036bfd2705233559974ed0a685c5a04364d2e8"
    end

    on_intel do
      url "https://github.com/maxgfr/pixvault/releases/download/v1.4.0/pixvault-linux-x64"
      sha256 "72f6d11a0630e30a9a73eed1c305052d700381f9f434fc8f8043dd7a04caba8e"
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
