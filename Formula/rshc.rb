class Rshc < Formula
  desc "Encrypt shell scripts into compiled binaries (Rust reimplementation of SHC)"
  homepage "https://github.com/maxgfr/rshc"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/rshc/releases/download/v1.7.0/rshc-macos-arm64"
      sha256 "d09fbe92edff8d112b5cfd1d7c733c4e9dab98891b8a0be49b8c20a7967d7058"
    end

    on_intel do
      url "https://github.com/maxgfr/rshc/releases/download/v1.7.0/rshc-macos-x64"
      sha256 "60f70e4819fefec29c8a2f12823a64437769f384edc5009464a29521f5b557d8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/maxgfr/rshc/releases/download/v1.7.0/rshc-linux-x64"
      sha256 "306e107d993db4a6c5974bcd7a28e3cb8717ec0bab8fff696a748e2b04da804f"
    end
  end

  resource "rshc-runner" do
    on_macos do
      on_arm do
        url "https://github.com/maxgfr/rshc/releases/download/v1.7.0/rshc-runner-macos-arm64"
        sha256 "62934671f73b82c919d87817882a670e0791900e8a8ceaf50de9bf61c3608ef0"
      end

      on_intel do
        url "https://github.com/maxgfr/rshc/releases/download/v1.7.0/rshc-runner-macos-x64"
        sha256 "da2aa335465c60419d57c5fa5bc66f2e031b04d095d4f4193a51c384e0c40814"
      end
    end

    on_linux do
      on_intel do
        url "https://github.com/maxgfr/rshc/releases/download/v1.7.0/rshc-runner-linux-x64"
        sha256 "5ad5338825b2c272976df15141fd5955ef626e2db85d7472c319fa808f6b3e70"
      end
    end
  end

  def install
    binary = Dir["rshc-*"].reject { |f| f.include?("runner") }.first

    if binary.nil?
      opoo "No rshc binary found"
      return
    end

    chmod 0755, binary
    bin.install binary => "rshc"

    resource("rshc-runner").stage do
      runner = Dir["rshc-runner-*"].first
      if runner
        chmod 0755, runner
        bin.install runner => "rshc-runner"
      end
    end
  end

  test do
    assert_match "rshc", shell_output("#{bin}/rshc --help 2>&1")
  end
end
