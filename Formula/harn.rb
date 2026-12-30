class Harn < Formula
  desc "Run a shell-first coding agent with API models, ChatGPT or the Claude CLI"
  homepage "https://harn.maxgfr.fr/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/harn/releases/download/v2.7.1/harn-macos-arm64"
      sha256 "681693172fa6bc70cc1e69566df0bfd588bb8c4273f80af3ed48f18772acd404"
    end

    on_intel do
      url "https://github.com/maxgfr/harn/releases/download/v2.7.1/harn-macos-x64"
      sha256 "1dfc6d7b829b8d9719398f8f44924b5615858ced85fdd59d73910405ce27d7f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/harn/releases/download/v2.7.1/harn-linux-arm64"
      sha256 "28cbc939c082df56a88b4f4238df601d26246aae1bd1ee1ebf1786c489e8f777"
    end

    on_intel do
      url "https://github.com/maxgfr/harn/releases/download/v2.7.1/harn-linux-x64"
      sha256 "4785c1c88ef26b56b207b5e81dd145d662d7dc872cdba82a4c536363591b3526"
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
