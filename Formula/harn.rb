class Harn < Formula
  desc "Run a shell-first coding agent with API models, ChatGPT or the Claude CLI"
  homepage "https://maxgfr.github.io/harn/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/harn/releases/download/v2.0.0/harn-macos-arm64"
      sha256 "eb71ba7d26e6102270f2ab1bd8e808dd80eefd606667b9a3d1b6714d87e17bc9"
    end

    on_intel do
      url "https://github.com/maxgfr/harn/releases/download/v2.0.0/harn-macos-x64"
      sha256 "c38471b7871da495c5baf2df7a5dfd221bc7965efe2232663b99e1f6f9929587"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/harn/releases/download/v2.0.0/harn-linux-arm64"
      sha256 "2ec10de4cba82e03596a387b6b8fc0efa8db4aec7106fbf140ff74573b0dc604"
    end

    on_intel do
      url "https://github.com/maxgfr/harn/releases/download/v2.0.0/harn-linux-x64"
      sha256 "fe37bfafc9598562ecf88e3e198f85747e33ab002ea47f7d5118708ddecfcd95"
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
