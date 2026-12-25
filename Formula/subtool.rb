class Subtool < Formula
  desc "Download, translate, sync and fix subtitles"
  homepage "https://github.com/maxgfr/subtool"
  url "https://github.com/maxgfr/subtool/archive/refs/tags/v1.22.1.tar.gz"
  sha256 "561c3510454544abf358fda11160fc0d3454944dc17cfca3fcf94a9a3eded7c5"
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
