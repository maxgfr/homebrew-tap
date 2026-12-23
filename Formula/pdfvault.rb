class Pdfvault < Formula
  desc "Compress, merge, split, OCR, protect and convert PDFs and images locally"
  homepage "https://github.com/maxgfr/pdfvault"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/pdfvault/releases/download/v1.16.7/pdfvault-macos-arm64"
      sha256 "18dbd43e1c8a5771e7c3a128431a61d06583c3d940b7770599a6826b743ff4b9"
    end

    on_intel do
      url "https://github.com/maxgfr/pdfvault/releases/download/v1.16.7/pdfvault-macos-x64"
      sha256 "479300f6d8797c7259a7454f35d3497465164975a78d2dd5bc16b793a97189fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/pdfvault/releases/download/v1.16.7/pdfvault-linux-arm64"
      sha256 "51f8ba2ae3dea6a9b12d119f6fdc0b4a386d197783edf14f4c6b4034b79e9bd6"
    end

    on_intel do
      url "https://github.com/maxgfr/pdfvault/releases/download/v1.16.7/pdfvault-linux-x64"
      sha256 "746724da2c974dd6e504fb8c1992d3e10b2ea4ac0200695c840674918df2cf0a"
    end
  end

  def install
    binary = Dir["pdfvault-*"].first
    odie "No pdfvault binary found" if binary.nil?

    chmod 0755, binary
    bin.install binary => "pdfvault"
  end

  def caveats
    <<~EOS
      The agent skill installs into any coding agent (Claude Code, Codex, OpenCode, Cursor...):
        npx skills add maxgfr/pdfvault
      `pdfvault skill` prints the copy that matches this version.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/pdfvault --version").strip
    # Offline: a one-page PDF, rotated, then read back.
    (testpath/"in.pdf").write <<~PDF
      %PDF-1.4
      1 0 obj
      << /Type /Catalog /Pages 2 0 R >>
      endobj
      2 0 obj
      << /Type /Pages /Kids [3 0 R] /Count 1 >>
      endobj
      3 0 obj
      << /Type /Page /Parent 2 0 R /MediaBox [0 0 200 200] >>
      endobj
      trailer
      << /Root 1 0 R >>
      %%EOF
    PDF
    system bin/"pdfvault", "rotate", testpath/"in.pdf", "--angle", "90", "-o", testpath/"out.pdf", "--quiet"
    info = shell_output("#{bin}/pdfvault info #{testpath}/out.pdf --json")
    assert_match '"rotation": 90', info
    assert_match "name: pdfvault", shell_output("#{bin}/pdfvault skill")
  end
end
