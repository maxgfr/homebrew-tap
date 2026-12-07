class Pdfvault < Formula
  desc "Compress, merge, split, OCR, protect and convert PDFs and images locally"
  homepage "https://github.com/maxgfr/pdfvault"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/pdfvault/releases/download/v1.16.5/pdfvault-macos-arm64"
      sha256 "08e319e75ce719efa7dec92a45d3fd4f925e0426bca4fb05e13c12c79eb8399f"
    end

    on_intel do
      url "https://github.com/maxgfr/pdfvault/releases/download/v1.16.5/pdfvault-macos-x64"
      sha256 "b6e189f9c8169501787d4d5a0609d3514654fd586eaa7ac6ef9b8da8fce4df22"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/pdfvault/releases/download/v1.16.5/pdfvault-linux-arm64"
      sha256 "b96350ae75e4c670d754e187e50297f8483730b71185d82f93f28466deb5da50"
    end

    on_intel do
      url "https://github.com/maxgfr/pdfvault/releases/download/v1.16.5/pdfvault-linux-x64"
      sha256 "7d5cc901f61b1be00bf80f8775dd4a250aafc45263227b1f01fabd91dc4f13fe"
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
