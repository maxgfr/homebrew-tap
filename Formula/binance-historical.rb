class BinanceHistorical < Formula
  desc "Download historical klines from the Binance API as JSON or CSV"
  homepage "https://github.com/maxgfr/binance-historical"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/binance-historical/releases/download/v2.2.2/binance-historical-macos-arm64"
      sha256 "3201deb157772da25123f709a354db1cb6fe1975297234d1fddee14724b99f2d"
    end

    on_intel do
      url "https://github.com/maxgfr/binance-historical/releases/download/v2.2.2/binance-historical-macos-x64"
      sha256 "f4e4dc8f00e482b0c75f7ab8f9af92c17958dbbb9a8c88889944ab8a572dc401"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/maxgfr/binance-historical/releases/download/v2.2.2/binance-historical-linux-x64"
      sha256 "ef7fcbbb3ac92e3d2ba450a64a372ee7d2545a16a587d501d722355eefdefec2"
    end
  end

  def install
    # Determine which binary was downloaded based on the filename
    binary = Dir["binance-historical-*"].first

    if binary.nil?
      opoo "No binance-historical binary found"
      return
    end

    # Make it executable
    chmod 0755, binary

    # Install to bin with consistent name
    bin.install binary => "binance-historical"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/binance-historical --version")
  end
end
