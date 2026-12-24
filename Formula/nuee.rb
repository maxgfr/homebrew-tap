class Nuee < Formula
  desc "Share compute, files and hosting over a private short-lived cloud from one link"
  homepage "https://github.com/maxgfr/nuee"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/nuee/releases/download/v0.12.0/nuee-aarch64-apple-darwin"
      sha256 "5672e8a101795ae54f743b22712f5794c6735141546faf10bb95842f2a95c26d"
    end

    on_intel do
      url "https://github.com/maxgfr/nuee/releases/download/v0.12.0/nuee-x86_64-apple-darwin"
      sha256 "5aaa2939e93c8071278137fbccdd89fcb26c58691dbcdccea1c1956b0f5b0b76"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/nuee/releases/download/v0.12.0/nuee-aarch64-unknown-linux-gnu"
      sha256 "3c4593a0af083b6a7523abbbd9860b269f633c4b3e4dd922174ee59f5535093c"
    end

    on_intel do
      url "https://github.com/maxgfr/nuee/releases/download/v0.12.0/nuee-x86_64-unknown-linux-gnu"
      sha256 "94c7f4aa0248c49028d73b6597ecd629c0a8a5416938564971fed8bd0beec465"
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
