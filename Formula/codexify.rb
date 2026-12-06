class Codexify < Formula
  desc "Manage Codex profiles, notifications, config backups and keep-awake sessions"
  homepage "https://github.com/maxgfr/codexify"
  license "MIT"

  depends_on "maxgfr/tap/conforme"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/codexify/releases/download/v0.3.0/codexify-macos-arm64"
      sha256 "5e78234e0838eea32c8d73cf06c257a4372800579d62335128499293b80c44af"
    end

    on_intel do
      url "https://github.com/maxgfr/codexify/releases/download/v0.3.0/codexify-macos-x64"
      sha256 "e85e715a3ea75d69b3e939e78b4450bf1749730970f2622404b7d8d831ff5a45"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/codexify/releases/download/v0.3.0/codexify-linux-arm64"
      sha256 "5363bb996acc1218f6f76fdc2a1bf09e00f2fdb01d1fa8ebc247f6a97bade89a"
    end

    on_intel do
      url "https://github.com/maxgfr/codexify/releases/download/v0.3.0/codexify-linux-x64"
      sha256 "1640eb2b163e40adbcf48324cdeb9635cf0520e62e91875b397f0fd43d333092"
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
    assert_match "codexify 0.3.0", shell_output("#{bin}/codexify --version")
  end
end
