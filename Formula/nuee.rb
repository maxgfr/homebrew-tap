class Nuee < Formula
  desc "Share compute, files and hosting over a private short-lived cloud from one link"
  homepage "https://github.com/maxgfr/nuee"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/nuee/releases/download/v0.12.1/nuee-aarch64-apple-darwin"
      sha256 "bce21a97a41582da76657a3b2c9f8c5a52160c26acd44624cdb0df05d45cf268"
    end

    on_intel do
      url "https://github.com/maxgfr/nuee/releases/download/v0.12.1/nuee-x86_64-apple-darwin"
      sha256 "0d96b28a607e327ff16bbe585c92aca8a3be709eb4a779a77c3667b8ba63b975"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/nuee/releases/download/v0.12.1/nuee-aarch64-unknown-linux-gnu"
      sha256 "6753c38481d9b3345d1493d9f471e9de7f725a042c1c83328c92d301c265c506"
    end

    on_intel do
      url "https://github.com/maxgfr/nuee/releases/download/v0.12.1/nuee-x86_64-unknown-linux-gnu"
      sha256 "a3c808e39de776d8b12c171daf77a324fe68b94009b1eeebe932b1d63ec07c1d"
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
