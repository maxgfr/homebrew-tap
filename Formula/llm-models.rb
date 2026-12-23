class LlmModels < Formula
  desc "Find, compare and price LLM models from OpenRouter and models.dev"
  homepage "https://github.com/maxgfr/llm-models"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/llm-models/releases/download/v1.16.8/llm-models-macos-arm64"
      sha256 "8a4c07bba399afe75a7a50a03bc4ff5faed24a3e9327a2e305e0c3514a1a7293"
    end

    on_intel do
      url "https://github.com/maxgfr/llm-models/releases/download/v1.16.8/llm-models-macos-x64"
      sha256 "b2f0048e946964c02b52a9bd6004b901d05d35713a6acf0bb77f654a62a914f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/llm-models/releases/download/v1.16.8/llm-models-linux-arm64"
      sha256 "e15b80d03780708730f0c538f92d23e5d289291915f768bb7b48135e01f11d8f"
    end

    on_intel do
      url "https://github.com/maxgfr/llm-models/releases/download/v1.16.8/llm-models-linux-x64"
      sha256 "bd6397011fca1e303836e923d62b6ca049836d4f90fe1076d42a9a7d856fc777"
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
