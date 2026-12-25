class BinanceHistorical < Formula
  desc "Download historical klines from the Binance API as JSON or CSV"
  homepage "https://github.com/maxgfr/binance-historical"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/binance-historical/releases/download/v2.2.5/binance-historical-macos-arm64"
      sha256 "762e240d9d4ce06a1238667652291db81c487121eb2464ec816f5100040ece5d"
    end

    on_intel do
      url "https://github.com/maxgfr/binance-historical/releases/download/v2.2.5/binance-historical-macos-x64"
      sha256 "152b85294dbaad3467170657bde7d570f1428d2a72695af3662d29f4f0626b9c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/maxgfr/binance-historical/releases/download/v2.2.5/binance-historical-linux-x64"
      sha256 "cf8e44c30a3e708e5f33d2d69439040cb222feae17d0deda129fb6aebd566839"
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
