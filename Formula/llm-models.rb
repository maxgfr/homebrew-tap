class LlmModels < Formula
  desc "Find, compare and price LLM models from OpenRouter and models.dev"
  homepage "https://github.com/maxgfr/llm-models"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/llm-models/releases/download/v1.16.4/llm-models-macos-arm64"
      sha256 "6e5c27529d086869dea64bf9a19cc131142c96fee7e9feb2546b6544021d8a31"
    end

    on_intel do
      url "https://github.com/maxgfr/llm-models/releases/download/v1.16.4/llm-models-macos-x64"
      sha256 "355f4d0fd40137b24701d637879766f9e583233f7fb19c46a69754d39742e3f0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/llm-models/releases/download/v1.16.4/llm-models-linux-arm64"
      sha256 "9530a412b93365adeacddc02b958299d13330e81c3854bce29eb63eee89f3bdc"
    end

    on_intel do
      url "https://github.com/maxgfr/llm-models/releases/download/v1.16.4/llm-models-linux-x64"
      sha256 "34dfc6be950a5a75cf30d997468414aba5102f1b90a3f353963eca6c0502a9ab"
    end
  end

  def install
    binary = Dir["llm-models-*"].first

    if binary.nil?
      opoo "No llm-models binary found"
      return
    end

    chmod 0755, binary
    bin.install binary => "llm-models"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/llm-models --version")
  end
end
