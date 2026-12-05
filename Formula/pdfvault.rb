class Pdfvault < Formula
  desc "Compress, merge, split, OCR, protect and convert PDFs and images locally"
  homepage "https://github.com/maxgfr/pdfvault"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/pdfvault/releases/download/v1.16.3/pdfvault-macos-arm64"
      sha256 "babf1c3ba4715a4bdffcd1fd4282f40633b38c41132229aaae09fdd37515061f"
    end

    on_intel do
      url "https://github.com/maxgfr/pdfvault/releases/download/v1.16.3/pdfvault-macos-x64"
      sha256 "afa4ebb9fa678a1704e586545faa42cefb0b9fb49748b3e51a8271b283fe2709"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/pdfvault/releases/download/v1.16.3/pdfvault-linux-arm64"
      sha256 "515d2c13678cde759674974368c3eec93ea791042d37cbe3a1c9b4e9a2707ce4"
    end

    on_intel do
      url "https://github.com/maxgfr/pdfvault/releases/download/v1.16.3/pdfvault-linux-x64"
      sha256 "7d062de071018231da6ad847b634533694498c0a569ebe89f1af0076d959e3cb"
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
