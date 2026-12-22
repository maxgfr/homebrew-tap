class Subtool < Formula
  desc "Download, translate, sync and fix subtitles"
  homepage "https://github.com/maxgfr/subtool"
  url "https://github.com/maxgfr/subtool/archive/refs/tags/v1.21.3.tar.gz"
  sha256 "66ea6407511df14bab034218e280a0461e26018db4858e41289eafe3afdfe8bc"
  license "MIT"

  depends_on "curl"
  depends_on "jq"
  depends_on "translate-shell"
  depends_on "ffmpeg" => :recommended
  depends_on "uv" => :recommended

  def install
    bin.install "subtool.sh" => "subtool"
  end

  test do
    system bin/"subtool", "--version"
  end
end
