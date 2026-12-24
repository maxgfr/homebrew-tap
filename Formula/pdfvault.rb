class Pdfvault < Formula
  desc "Compress, merge, split, OCR, protect and convert PDFs and images locally"
  homepage "https://github.com/maxgfr/pdfvault"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/pdfvault/releases/download/v1.18.2/pdfvault-macos-arm64"
      sha256 "3cb71d8e968b9feeb8d6ec4e7230bb32b0409e37c1269978df99ea04bc1cc919"
    end

    on_intel do
      url "https://github.com/maxgfr/pdfvault/releases/download/v1.18.2/pdfvault-macos-x64"
      sha256 "3b1c113d6aeafa4d16ee8b6c14c1a48ac029212a6207a69838807dd7f614e299"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/pdfvault/releases/download/v1.18.2/pdfvault-linux-arm64"
      sha256 "232b57ff3888d34580587ec7a4c911119d57df163ada9eb5bd4189d96ad6c974"
    end

    on_intel do
      url "https://github.com/maxgfr/pdfvault/releases/download/v1.18.2/pdfvault-linux-x64"
      sha256 "ba7cb9017a6e05d9e3f23f2af300b15ad5946a1baea55c95f81dcf0884f18b82"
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
