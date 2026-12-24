class BinanceHistorical < Formula
  desc "Download historical klines from the Binance API as JSON or CSV"
  homepage "https://github.com/maxgfr/binance-historical"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/binance-historical/releases/download/v2.2.3/binance-historical-macos-arm64"
      sha256 "f8905094e8f9c11e3ea175f27468e44eddee3773cead6f9a5387e2750583a150"
    end

    on_intel do
      url "https://github.com/maxgfr/binance-historical/releases/download/v2.2.3/binance-historical-macos-x64"
      sha256 "ae7590d391daffb8aeee1d1b125ec825ee207bc3bd19496c0608c713f6b55b83"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/maxgfr/binance-historical/releases/download/v2.2.3/binance-historical-linux-x64"
      sha256 "34832b648feec16a8dec06e6cce634560afc165b1ada7176539c381cae1733c0"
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
