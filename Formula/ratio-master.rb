class RatioMaster < Formula
  desc "Manage torrent ratios by sending real HTTP announce requests to trackers"
  homepage "https://github.com/maxgfr/ratio-master"
  url "https://github.com/maxgfr/ratio-master/archive/refs/tags/v1.3.5.tar.gz"
  sha256 "2f050f031322844b3e6d658090a02a9677dd02df461d2d30aa4c192356475345"
  license "MIT"

  def install
    bin.install "ratio-master.sh" => "ratio-master"
  end

  test do
    system bin/"ratio-master", "--version"
  end
end
