class RatioMaster < Formula
  desc "Manage torrent ratios by sending real HTTP announce requests to trackers"
  homepage "https://github.com/maxgfr/ratio-master"
  url "https://github.com/maxgfr/ratio-master/archive/refs/tags/v1.3.4.tar.gz"
  sha256 "6efd594b8f5cdc6d8cb65af82584eea0bbc5acf990ca343cf5bdbfb1c6c217c6"
  license "MIT"

  def install
    bin.install "ratio-master.sh" => "ratio-master"
  end

  test do
    system bin/"ratio-master", "--version"
  end
end
