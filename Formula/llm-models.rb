class LlmModels < Formula
  desc "Find, compare and price LLM models from OpenRouter and models.dev"
  homepage "https://github.com/maxgfr/llm-models"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/llm-models/releases/download/v1.16.10/llm-models-macos-arm64"
      sha256 "235966edeb968f2a3493b4bbf5b184d56a35f582dc23e9587034ce1b5b4af565"
    end

    on_intel do
      url "https://github.com/maxgfr/llm-models/releases/download/v1.16.10/llm-models-macos-x64"
      sha256 "8c4efdcb014bfa68f496ca58f1b77e9bd4a95d40ff2e7a71185e83423b591321"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/llm-models/releases/download/v1.16.10/llm-models-linux-arm64"
      sha256 "1e75fd115a826f86f3a27d27f7042a46d6aea248beaeb72fcbf5614fccbbb7cf"
    end

    on_intel do
      url "https://github.com/maxgfr/llm-models/releases/download/v1.16.10/llm-models-linux-x64"
      sha256 "484def5441f9dd9b86664e3c0a5effc642cc8027f9217c61864e8da864bf5821"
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
