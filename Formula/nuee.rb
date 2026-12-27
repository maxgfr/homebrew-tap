class Nuee < Formula
  desc "Share compute, files and hosting over a private short-lived cloud from one link"
  homepage "https://github.com/maxgfr/nuee"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/nuee/releases/download/v0.12.2/nuee-aarch64-apple-darwin"
      sha256 "12c01db35b8ae91eaa23222b5c542c9d67a839279c772f98584088c2f99a9037"
    end

    on_intel do
      url "https://github.com/maxgfr/nuee/releases/download/v0.12.2/nuee-x86_64-apple-darwin"
      sha256 "d4c21138de9703b35f1467fca8e995b90e98770b221ce3f66d858e28115cdbc2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/nuee/releases/download/v0.12.2/nuee-aarch64-unknown-linux-gnu"
      sha256 "5c10f4c2be9ef7bc9dfc5f34312e52273af3b2a0f76c9ae67a767c04ac742e55"
    end

    on_intel do
      url "https://github.com/maxgfr/nuee/releases/download/v0.12.2/nuee-x86_64-unknown-linux-gnu"
      sha256 "0053b7982f919dedc36e3ce8392071d6ea016adb71332504687c05283e115057"
    end
  end

  def install
    binary = Dir["nuee-*"].first

    if binary.nil?
      opoo "No nuee binary found"
      return
    end

    chmod 0755, binary
    bin.install binary => "nuee"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nuee --version")
    # Offline self-check: wasm golden outputs, links, signatures, encryption, an in-memory swarm.
    assert_match "selftest ok", shell_output("#{bin}/nuee selftest")
    # The identity key is created once in the config dir and read back on the next run.
    config = testpath/"config"
    first = shell_output("#{bin}/nuee --config-dir #{config} id").lines.first.strip
    assert_match(/\A\h{64}\z/, first)
    assert_equal first, shell_output("#{bin}/nuee --config-dir #{config} id").lines.first.strip
    assert_path_exists config/"secret.key"
  end
end
