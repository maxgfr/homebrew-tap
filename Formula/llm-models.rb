class LlmModels < Formula
  desc "Find, compare and price LLM models from OpenRouter and models.dev"
  homepage "https://github.com/maxgfr/llm-models"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/llm-models/releases/download/v1.16.3/llm-models-macos-arm64"
      sha256 "8999c93f54c9d4afd526701582533114be9b874c43ff156ae97b9e1a4187cd17"
    end

    on_intel do
      url "https://github.com/maxgfr/llm-models/releases/download/v1.16.3/llm-models-macos-x64"
      sha256 "4c68976df5e9a99b10039f562ab289d4ce687d04cf4f57ac7ec3373a9ffd470e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/llm-models/releases/download/v1.16.3/llm-models-linux-arm64"
      sha256 "d31297aecb886d72cb327ddd5734c44c068e143e044ebc594d7ae76096f32db1"
    end

    on_intel do
      url "https://github.com/maxgfr/llm-models/releases/download/v1.16.3/llm-models-linux-x64"
      sha256 "c43b5d3ef137444d1b847611415e56795ac8308cee9a2dcecb623573ce49f4c2"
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
