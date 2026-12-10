class Harn < Formula
  desc "Run a minimal coding agent with any model or your ChatGPT plan"
  homepage "https://github.com/maxgfr/harn"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/harn/releases/download/v1.0.0/harn-macos-arm64"
      sha256 "6b12a0de4178b64d96defae56f69869e2b7611f0668d39e1f8dc781c6eef5482"
    end

    on_intel do
      url "https://github.com/maxgfr/harn/releases/download/v1.0.0/harn-macos-x64"
      sha256 "d2492730e5511f0c0df5acc694f92720fd7202dc4630c674c8ef4927fd232a11"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/harn/releases/download/v1.0.0/harn-linux-arm64"
      sha256 "a94926355137e10ba620f4532ff3125662b7a20d399996e187c9d20d39aa2ad6"
    end

    on_intel do
      url "https://github.com/maxgfr/harn/releases/download/v1.0.0/harn-linux-x64"
      sha256 "2a4e2363d32da1f0533691f194db7db2cde5bc79f0033626d44a78607a67604b"
    end
  end

  def install
    binary = Dir["harn-*"].first

    odie "No harn binary found" if binary.nil?

    chmod 0755, binary
    bin.install binary => "harn"
  end

  test do
    assert_match "harn #{version}", shell_output("#{bin}/harn --version")
  end
end
