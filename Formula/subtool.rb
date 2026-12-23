class Subtool < Formula
  desc "Download, translate, sync and fix subtitles"
  homepage "https://github.com/maxgfr/subtool"
  url "https://github.com/maxgfr/subtool/archive/refs/tags/v1.21.6.tar.gz"
  sha256 "cf6b32bb7141fd6b6a67d40a239bba09649a0e41617c208f345e076306ac59a2"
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
