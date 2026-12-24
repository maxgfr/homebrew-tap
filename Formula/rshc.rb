class Rshc < Formula
  desc "Encrypt shell scripts into compiled binaries (Rust reimplementation of SHC)"
  homepage "https://github.com/maxgfr/rshc"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/rshc/releases/download/v1.7.2/rshc-macos-arm64"
      sha256 "735550efbf20aa33f8324ec588d7b2537a9aec7c851a9289e1b6af50eb1729cf"
    end

    on_intel do
      url "https://github.com/maxgfr/rshc/releases/download/v1.7.2/rshc-macos-x64"
      sha256 "94c3b9cf7ee2780c12801177db270028a17995e3a999c9fa92d7e903de0812cc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/maxgfr/rshc/releases/download/v1.7.2/rshc-linux-x64"
      sha256 "1cd9d1298c6d4cae041e58cad1cbc2fa618bcb1174fbfc020d7addbba447cd81"
    end
  end

  resource "rshc-runner" do
    on_macos do
      on_arm do
        url "https://github.com/maxgfr/rshc/releases/download/v1.7.2/rshc-runner-macos-arm64"
        sha256 "6e956473b9f30311de9dd97d1f92375d0fc7482d80e9557fd9a6981268f90fe5"
      end

      on_intel do
        url "https://github.com/maxgfr/rshc/releases/download/v1.7.2/rshc-runner-macos-x64"
        sha256 "fd4e80ced84b8730b7170a11d3c156aa7f018a100e1b489b0e0771c860d2107f"
      end
    end

    on_linux do
      on_intel do
        url "https://github.com/maxgfr/rshc/releases/download/v1.7.2/rshc-runner-linux-x64"
        sha256 "e0e6f03a49fc2f66e77507f7f0e45b178e54c8eb7c425a49cf6849e2c594da8e"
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
