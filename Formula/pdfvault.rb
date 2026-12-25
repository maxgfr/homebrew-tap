class Pdfvault < Formula
  desc "Compress, merge, split, OCR, protect and convert PDFs and images locally"
  homepage "https://github.com/maxgfr/pdfvault"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/pdfvault/releases/download/v1.18.4/pdfvault-macos-arm64"
      sha256 "8792488bdb103aaaa8fcd684b7576cc3e01279d4e08ceaf1b6cec0125f00577f"
    end

    on_intel do
      url "https://github.com/maxgfr/pdfvault/releases/download/v1.18.4/pdfvault-macos-x64"
      sha256 "2a88c2430ea5bdb72c751271d0d63086b163fb2580cffea7ede78aa0efa59134"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/pdfvault/releases/download/v1.18.4/pdfvault-linux-arm64"
      sha256 "db49d16c552c8e629cead6ca51bbf539890d42ed99fa3278f0dc52d5291e9f9a"
    end

    on_intel do
      url "https://github.com/maxgfr/pdfvault/releases/download/v1.18.4/pdfvault-linux-x64"
      sha256 "bbd55d9c6267d5682d754cebbad8da026374e1a276756c65c91cff18e1006f6b"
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
