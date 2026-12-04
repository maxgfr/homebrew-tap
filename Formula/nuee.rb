class Nuee < Formula
  desc "Share compute, files and hosting over a private short-lived cloud from one link"
  homepage "https://github.com/maxgfr/nuee"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/nuee/releases/download/v0.10.2/nuee-aarch64-apple-darwin"
      sha256 "88745acff2fad0df5e17909de8aeb2feef5c042f83577d25410b631eb371121c"
    end

    on_intel do
      url "https://github.com/maxgfr/nuee/releases/download/v0.10.2/nuee-x86_64-apple-darwin"
      sha256 "1ff79c49ac34896e6f849dab51a8ba314dc6f96f3468e27a86ecf77f6af92b70"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/nuee/releases/download/v0.10.2/nuee-aarch64-unknown-linux-gnu"
      sha256 "b29343da14b2f457b4a5d19ca7df8a677d3ec8e568f70d53a40e6a0d75081f8e"
    end

    on_intel do
      url "https://github.com/maxgfr/nuee/releases/download/v0.10.2/nuee-x86_64-unknown-linux-gnu"
      sha256 "79b847e093167991f39d1399509fab9e1f8448b6eb011cd49272efdea06cfc00"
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
