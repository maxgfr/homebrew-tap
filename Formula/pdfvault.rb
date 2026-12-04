class Pdfvault < Formula
  desc "Compress, merge, split, OCR, protect and convert PDFs and images locally"
  homepage "https://github.com/maxgfr/pdfvault"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/pdfvault/releases/download/v1.16.0/pdfvault-macos-arm64"
      sha256 "e61982e699081d7c6aa99561522908c64dcc6ff330831720b6777183bb9c213a"
    end

    on_intel do
      url "https://github.com/maxgfr/pdfvault/releases/download/v1.16.0/pdfvault-macos-x64"
      sha256 "870a80a14fec67230b7b35f29faf427ad62053e120bb8097e8086b08fee75ea1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/pdfvault/releases/download/v1.16.0/pdfvault-linux-arm64"
      sha256 "50e76379815857e13e517f70c66a6739d2cd5a78436d794351878580a3a976c7"
    end

    on_intel do
      url "https://github.com/maxgfr/pdfvault/releases/download/v1.16.0/pdfvault-linux-x64"
      sha256 "898901004128633065ee560d35463d23ce8b9b331789eeb6a4e82b939f49d50a"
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
