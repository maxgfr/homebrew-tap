class RatioMaster < Formula
  desc "Manage torrent ratios by sending real HTTP announce requests to trackers"
  homepage "https://github.com/maxgfr/ratio-master"
  url "https://github.com/maxgfr/ratio-master/archive/refs/tags/v1.3.3.tar.gz"
  sha256 "20ae84588fa842f3e0c88da421867ecb4ebbfd924f9f380d77fe23442b6c1fbb"
  license "MIT"

  def install
    bin.install "ratio-master.sh" => "ratio-master"
  end

  test do
    system bin/"ratio-master", "--version"
  end
end
