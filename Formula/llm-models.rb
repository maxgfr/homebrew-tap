class LlmModels < Formula
  desc "Find, compare and price LLM models from OpenRouter and models.dev"
  homepage "https://github.com/maxgfr/llm-models"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maxgfr/llm-models/releases/download/v1.16.5/llm-models-macos-arm64"
      sha256 "69c657a975ef10c44983286839bf2f625433055e57841df094227b53c534365b"
    end

    on_intel do
      url "https://github.com/maxgfr/llm-models/releases/download/v1.16.5/llm-models-macos-x64"
      sha256 "f3ef9bd2054da197b172420889ec332fa5eb1ca15f822df65ef416fbe3b5deaf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maxgfr/llm-models/releases/download/v1.16.5/llm-models-linux-arm64"
      sha256 "d1511bb2f010ab29969fb9d563791e5d76bd67956c38c686765b3a6caa71ec74"
    end

    on_intel do
      url "https://github.com/maxgfr/llm-models/releases/download/v1.16.5/llm-models-linux-x64"
      sha256 "606f03abf378e7ce627d8c8097db342ba3f23a3b4c30f73216c99aaf59b8989e"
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
