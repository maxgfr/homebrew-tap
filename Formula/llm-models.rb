class LlmModels < Formula
  desc "Find, compare and price LLM models from OpenRouter and models.dev"
  homepage "https://github.com/maxgfr/llm-models"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/llm-models/releases/download/v1.16.7/llm-models-macos-arm64"
      sha256 "a1370c367e061a7912558f87def459f9876f8b2450437d474a65bcb6520d628b"
    end

    on_intel do
      url "https://github.com/maxgfr/llm-models/releases/download/v1.16.7/llm-models-macos-x64"
      sha256 "9a2ece0d91c5f4c70f4a3a4e92f31cbd78fdae8dac8ea274da2a4f617e1896b0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/llm-models/releases/download/v1.16.7/llm-models-linux-arm64"
      sha256 "5334542ed58d2cad0020c8a17efcfdcffcf663663d0e65efed9a926098947fec"
    end

    on_intel do
      url "https://github.com/maxgfr/llm-models/releases/download/v1.16.7/llm-models-linux-x64"
      sha256 "044c9e9cbfa0795188a7221598e288b28ff6fd7f64ed2b4e8849431c4495ae40"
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
