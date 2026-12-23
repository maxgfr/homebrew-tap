class Subtool < Formula
  desc "Download, translate, sync and fix subtitles"
  homepage "https://github.com/maxgfr/subtool"
  url "https://github.com/maxgfr/subtool/archive/refs/tags/v1.21.7.tar.gz"
  sha256 "9bc402eb9d2118e6fbcc16819c230a4238da7cf31866618453a2d4940fd6d3d0"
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
