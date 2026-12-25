class Subtool < Formula
  desc "Download, translate, sync and fix subtitles"
  homepage "https://github.com/maxgfr/subtool"
  url "https://github.com/maxgfr/subtool/archive/refs/tags/v1.21.8.tar.gz"
  sha256 "03449bb846871fae1e4491722bb77b77d2d71561776da88c879c04db4525063e"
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
