class Nuee < Formula
  desc "Share compute, files and hosting over a private short-lived cloud from one link"
  homepage "https://github.com/maxgfr/nuee"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/nuee/releases/download/v0.10.3/nuee-aarch64-apple-darwin"
      sha256 "5cf1fbc8b34ae3db534a5d0a17972fc7d2ddc84dd3a29d87f7153b8872438d1f"
    end

    on_intel do
      url "https://github.com/maxgfr/nuee/releases/download/v0.10.3/nuee-x86_64-apple-darwin"
      sha256 "6252ac7e57c85abdb4ef7b1ae6899108ad97cc6cf75030b56114524d8e923966"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/nuee/releases/download/v0.10.3/nuee-aarch64-unknown-linux-gnu"
      sha256 "ac0a42c4bbdf03e42d39a55693ee4d30bf9a47d4297b0b0d3b9c989f8558d31d"
    end

    on_intel do
      url "https://github.com/maxgfr/nuee/releases/download/v0.10.3/nuee-x86_64-unknown-linux-gnu"
      sha256 "27f1eb6904c2dc2c0d9aded5fcd4c39d040d7a1452e9749b81c2d47d860cc9c4"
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
