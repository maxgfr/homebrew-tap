class Codexify < Formula
  desc "Manage Codex profiles, notifications, config backups and keep-awake sessions"
  homepage "https://github.com/maxgfr/codexify"
  license "MIT"

  depends_on "maxgfr/tap/conforme"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/codexify/releases/download/v0.4.0/codexify-macos-arm64"
      sha256 "87dc24573e17af5bb7b5ef2d9a68b9b358ac07abce3c0102e8b9c5700a1dafff"
    end

    on_intel do
      url "https://github.com/maxgfr/codexify/releases/download/v0.4.0/codexify-macos-x64"
      sha256 "bbe705a4bb8a0b6cff55ae05a3cdf9ca11db330ec7d49d2f2dbea08566dea588"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/codexify/releases/download/v0.4.0/codexify-linux-arm64"
      sha256 "e08c7e051215557a0b3d4067595c3139069e95f5b86eb0c912ef8be566809206"
    end

    on_intel do
      url "https://github.com/maxgfr/codexify/releases/download/v0.4.0/codexify-linux-x64"
      sha256 "11fee2f213facdfe86de41236f07079088d369074712c19780d78133d9ecc710"
    end
  end

  def install
    binary = Dir["codexify-*"].first

    if binary.nil?
      opoo "No codexify binary found"
      return
    end

    chmod 0755, binary
    bin.install binary => "codexify"
  end

  test do
    assert_match "codexify 0.4.0", shell_output("#{bin}/codexify --version")
  end
end
