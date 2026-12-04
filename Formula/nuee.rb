class Nuee < Formula
  desc "Share compute, files and hosting over a private short-lived cloud from one link"
  homepage "https://github.com/maxgfr/nuee"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/nuee/releases/download/v0.10.0/nuee-aarch64-apple-darwin"
      sha256 "98c91f91be95e336dab9dc3166074551d62f74ff23f413421ea7aed72c960566"
    end

    on_intel do
      url "https://github.com/maxgfr/nuee/releases/download/v0.10.0/nuee-x86_64-apple-darwin"
      sha256 "0ac46b3ef8bb5f51e24d55a5f6e761f73412d0624f33c1b00b45319e15d0ae4a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/nuee/releases/download/v0.10.0/nuee-aarch64-unknown-linux-gnu"
      sha256 "8d209e6bf897e251cc66981c529453413dd59343cf91813c5ef95886ed4374ad"
    end

    on_intel do
      url "https://github.com/maxgfr/nuee/releases/download/v0.10.0/nuee-x86_64-unknown-linux-gnu"
      sha256 "309c589b46437e765bf579431ecfed599b063cba99f5ca7f76ae91cb3ff9996a"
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
