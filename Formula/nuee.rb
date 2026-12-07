class Nuee < Formula
  desc "Share compute, files and hosting over a private short-lived cloud from one link"
  homepage "https://github.com/maxgfr/nuee"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/nuee/releases/download/v0.10.5/nuee-aarch64-apple-darwin"
      sha256 "5d40d193bf300b9a840b803cb4bd68340674d162c2b925d1d95f8fdbd04c07eb"
    end

    on_intel do
      url "https://github.com/maxgfr/nuee/releases/download/v0.10.5/nuee-x86_64-apple-darwin"
      sha256 "0287ae890e5b09adc88e4591e81ca96cad4056e12f8a813dbd1d5519b1239bec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/nuee/releases/download/v0.10.5/nuee-aarch64-unknown-linux-gnu"
      sha256 "90ced73341de029c5699e210cd41d2485323680fe569ee93372f1d948dac3acf"
    end

    on_intel do
      url "https://github.com/maxgfr/nuee/releases/download/v0.10.5/nuee-x86_64-unknown-linux-gnu"
      sha256 "4637ec8b38c963c87c4ad84e329400f975b2152de8926bc8edc383cfa40a70c2"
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
